(() => {
    'use strict';
    const table = $('#volunteers-table').DataTable({
        order:[[6, 'desc']],
        pageLength:10,
        lengthMenu:[10, 25, 50, 100],
        columnDefs:[{ targets:[0, 4], type:'string' }],
        language:{
            search:'Search volunteers:',
            lengthMenu:'Show _MENU_ volunteers',
            emptyTable:'No volunteers yet. New registrations will appear here.',
            zeroRecords:'No volunteers match your search or filters.',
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
