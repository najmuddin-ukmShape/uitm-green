const { test } = require('node:test');
const assert = require('node:assert/strict');
const { readFileSync } = require('node:fs');
const path = require('node:path');

const fragment = readFileSync(path.join(__dirname, '../src/main/webapp/WEB-INF/includes/registration-dialog.jspf'), 'utf8');
const input = fragment.match(/<input\b[^>]*name="phone"[^>]*>/)[0];
// HTML pattern constraints match the entire value using Unicode sets mode.
const pattern = new RegExp(`^(?:${input.match(/pattern="([^"]+)"/)[1]})$`, 'v');
const maxLength = Number(input.match(/maxlength="(\d+)"/)[1]);

test('accepts digit bounds and common domestic/international formatting', () => {
    for (const value of ['0123456789', '01131584080', '012 345 6789', '012-345-6789', '+60 12-345 6789', '123456789', '123456789012345', '+1 2 3 4 5 6 7 8 9 0 1 2 3 4 5']) {
        assert.ok(pattern.test(value), value);
        assert.ok(value.length <= maxLength, `maxlength must allow ${value}`);
    }
});

test('rejects the audit regression and malformed or insufficient digits', () => {
    for (const value of ['0--------', '0        ', '+--------', '', '+', '12345678', '1234567890123456', '012--3456789', '012  3456789', '012- 3456789', '012abc6789', '012+3456789', ' 0123456789', '0123456789 ', '0123456789-', '012\t3456789', '012\n3456789']) {
        assert.equal(pattern.test(value), false, value);
    }
    assert.match(input, /\brequired\b/, 'empty numbers must remain required');
});
