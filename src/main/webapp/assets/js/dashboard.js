(() => {
    'use strict';
    const table = $('#volunteers-table').DataTable({
        order:[[6, 'desc']],
        pageLength:10,
        lengthMenu:[10, 25, 50, 100],
        columnDefs:[{ targets:[0, 4], type:'string' }],
        language:{
            search:'Search volunteers',
            searchPlaceholder:'Name, student ID or program',
            lengthMenu:'Volunteers per page _MENU_',
            emptyTable:'<div class="register-empty"><span class="empty-symbol" aria-hidden="true"><svg viewBox="0 0 40 40"><path d="M32 7C12 4 5 13 8 25c3 12 23 13 25-1 1-6 0-12-1-17Z"/><path d="m14 17 12 13M19 22l1-8M24 27l7-1"/></svg></span><strong>Every movement starts with one.</strong><span>No volunteers yet. New registrations will appear here.</span></div>',
            zeroRecords:'<div class="register-empty register-empty-filtered"><strong>No matching volunteers</strong><span>Try another search or reset your filters.</span></div>',
            info:'Showing _START_ to _END_ of _TOTAL_ volunteers',
            infoEmpty:'No volunteers to display'
        }
    });
    const program = document.getElementById('filter-program');
    const shirt = document.getElementById('filter-shirt');
    // Read all records through DataTables, including rows on other pages.
    const programs = [...new Set(table.column(2).data().toArray().map(value => $('<span>').html(value).text()))].sort();
    programs.forEach(value => program.add(new Option(value, value)));
    ['XS', 'S', 'M', 'L', 'XL', '2XL', '3XL'].forEach(value => shirt.add(new Option(value, value)));
    const apply = () => {
        table.column(2).search(program.value, { exact:true });
        table.column(5).search(shirt.value, { exact:true });
        table.draw();
    };
    program.addEventListener('change', apply);
    shirt.addEventListener('change', apply);
    document.getElementById('clear-filters').addEventListener('click', () => {
        program.value = '';
        shirt.value = '';
        table.search('').columns().search('').draw();
    });
    document.getElementById('dashboard-filters').hidden = false;
    // A browser history restore must recheck session access after logout.
    window.addEventListener('pageshow', event => { if (event.persisted) window.location.reload(); });
})();
