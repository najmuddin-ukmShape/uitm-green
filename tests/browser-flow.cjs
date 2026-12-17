const assert = require('node:assert/strict');
const { randomUUID, randomInt } = require('node:crypto');
const { spawnSync } = require('node:child_process');
const { chromium } = require(process.env.PLAYWRIGHT_MODULE || 'playwright');

const base = process.env.APP_BASE_URL || 'http://localhost:8080/uitm-green-campus';
const prefix = `browser-${randomUUID()}`;
const emails = [];
const seed = randomInt(100000000, 999999980);
const screenshots = process.env.SCREENSHOT_DIR;
let browser;

async function main() {
    assert(process.env.TEST_ADMIN_USERNAME && process.env.TEST_ADMIN_PASSWORD, 'Set TEST_ADMIN_USERNAME and TEST_ADMIN_PASSWORD.');
    assert(process.env.DB_USER, 'Set DB_USER for cleanup of this run\'s test rows.');
    browser = await chromium.launch({ executablePath:process.env.CHROME_PATH || undefined, headless:true });
    const page = await browser.newPage({ viewport:{ width:1440, height:1000 }, reducedMotion:'reduce' });
    const errors = [];
    page.on('pageerror', error => errors.push(error.message));
    await page.goto(base + '/');
    await page.locator('[data-register]').first().click();
    const form = page.locator('#volunteer-form');
    await form.locator('[name=fullName]').fill('Clear this sample');
    await form.locator('[type=reset]').click();
    assert.equal(await form.locator('[name=fullName]').inputValue(), '');
    const data = {
        studentId:`8${seed}`, fullName:'Browser Test 00', programCode:'CS230',
        email:`${prefix}-00@student.uitm.edu.my`, phone:'012 345 6789', shirtSize:'M'
    };
    emails.push(data.email);
    for (const [name, value] of Object.entries(data)) {
        if (name === 'shirtSize') await form.locator(`[name=${name}]`).selectOption(value);
        else await form.locator(`[name=${name}]`).fill(value);
    }
    const response = page.waitForResponse(r => r.url() === base + '/register' && r.request().method() === 'POST');
    await form.locator('[type=submit]').click();
    assert.equal((await response).status(), 201);
    await page.locator('#form-feedback[data-state=success]').waitFor();
    assert.match(await page.locator('#form-feedback').innerText(), /Registration successful/);
    assert.equal(await form.locator('[name=studentId]').inputValue(), '');
    const csrfToken = await form.locator('[name=csrfToken]').inputValue();
    assert.equal((await page.request.post(base + '/register', { form:{ ...data, csrfToken } })).status(), 409);

    for (let i = 1; i < 13; i++) {
        const email = `${prefix}-${i}@student.uitm.edu.my`;
        emails.push(email);
        const created = await page.request.post(base + '/register', { form:{ ...data,
            studentId:`8${seed + i}`, fullName:`Browser Test ${String(i).padStart(2, '0')}`,
            programCode:i % 2 ? 'CS240' : 'CS230', shirtSize:i % 2 ? 'L' : 'M', email, csrfToken
        } });
        assert.equal(created.status(), 201);
    }

    await page.goto(base + '/login');
    await page.locator('[name=username]').fill(process.env.TEST_ADMIN_USERNAME);
    await page.locator('[name=password]').fill(process.env.TEST_ADMIN_PASSWORD);
    await page.locator('.login-password-toggle').click();
    assert.equal(await page.locator('[name=password]').getAttribute('type'), 'text');
    await page.locator('.login-password-toggle').click();
    await Promise.all([page.waitForURL(base + '/admin/dashboard'), page.locator('[type=submit]').click()]);
    await page.waitForFunction(() => window.jQuery?.fn.dataTable.isDataTable('#volunteers-table'));
    const count = () => page.evaluate(() => $('#volunteers-table').DataTable().rows({ search:'applied' }).count());
    await page.locator('.dt-search input').fill(prefix);
    assert.equal(await count(), 13);
    assert.equal(await page.locator('#volunteers-table tbody tr').count(), 10);
    await page.locator('.dt-paging-button.next').click();
    assert.equal(await page.locator('#volunteers-table tbody tr').count(), 3);
    await page.locator('#filter-program').selectOption('CS240');
    assert.equal(await count(), 6);
    await page.locator('#filter-shirt').selectOption('M');
    assert.equal(await count(), 0);
    await page.locator('#filter-shirt').selectOption('L');
    assert.equal(await count(), 6);
    await page.locator('#clear-filters').click();
    assert.equal(await page.locator('.dt-search input').inputValue(), '');
    await page.locator('#volunteers-table thead th').nth(1).click();
    await page.locator('#volunteers-table thead th').nth(2).click({ modifiers:['Shift'] });
    assert((await page.evaluate(() => $('#volunteers-table').DataTable().order())).length >= 2);

    for (const width of [320, 390, 768, 1440]) {
        await page.setViewportSize({ width, height:1000 });
        assert.equal(await page.evaluate(() => document.documentElement.scrollWidth), width);
        await page.evaluate(() => { document.activeElement?.blur(); window.scrollTo(0, 0); });
        if (screenshots && [390,1440].includes(width)) await page.screenshot({ path:`${screenshots}/dashboard-${width}.png`, fullPage:true });
    }
    await Promise.all([page.waitForURL(base + '/login?loggedOut=1'), page.locator('form[action$="/logout"] button').click()]);
    await page.goBack();
    await page.waitForURL(base + '/login');
    await page.goto(base + '/admin/dashboard');
    assert.equal(page.url(), base + '/login');

    const noJs = await browser.newContext({ javaScriptEnabled:false });
    const fallback = await noJs.newPage();
    await fallback.goto(base + '/login');
    await fallback.locator('[name=username]').fill(process.env.TEST_ADMIN_USERNAME);
    await fallback.locator('[name=password]').fill(process.env.TEST_ADMIN_PASSWORD);
    await Promise.all([fallback.waitForURL(base + '/admin/dashboard'), fallback.locator('[type=submit]').click()]);
    assert(await fallback.locator('#volunteers-table').isVisible());
    await fallback.locator('form[action$="/logout"] button').click();
    await noJs.close();
    assert.deepEqual(errors, []);
    console.log('PASS: browser registration/reset, duplicate feedback, database-backed login, password toggle, DataTables search/pagination/filters/multi-sort, four widths, logout protection and no-JavaScript login.');
}

main().catch(error => { console.error(error); process.exitCode = 1; }).finally(async () => {
    if (browser) await browser.close();
    if (emails.length) {
        const query = `DELETE FROM volunteers WHERE email IN (${emails.map(value => `'${value}'`).join(',')})`;
        const result = spawnSync(process.env.MYSQL_BIN || 'mysql', [
            '--protocol=TCP', `--host=${process.env.DB_HOST || '127.0.0.1'}`, `--port=${process.env.DB_PORT || '3307'}`,
            `--user=${process.env.DB_USER}`, `--database=${process.env.DB_NAME || 'uitm_green_campus'}`, '--execute', query
        ], { env:{ ...process.env, MYSQL_PWD:process.env.DB_PASSWORD || '' }, encoding:'utf8' });
        if (result.error || result.status !== 0) {
            console.error('Test row cleanup failed. Remove only rows with email prefix:', prefix);
            process.exitCode = 1;
        } else console.log('Cleaned this run\'s synthetic registrations.');
    }
});
