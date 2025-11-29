// Feather icons
document.addEventListener("DOMContentLoaded", function () {
    if (window.feather) feather.replace();
});


// Active link highlighter (matches current path)
(function () {
    var links = document.querySelectorAll('.nav a[href]');
    var here = (location.pathname || '').toLowerCase();
    links.forEach(function (a) {
        var href = (a.getAttribute('href') || '').replace('~/', '/').toLowerCase();
        if (!href) return;
        if (here.endsWith(href) || (href !== '/' && here.indexOf(href) >= 0)) a.classList.add('active');
    });
})();

// Mobile sidebar toggle with scrim
(function () {
    var sidebar = document.getElementById('sidebar');
    var scrim = document.getElementById('scrim');
    var openBtn = document.getElementById('openMenu');

    if (!sidebar || !scrim || !openBtn) return;

    function open() { sidebar.classList.add('open'); scrim.classList.add('show'); }
    function close() { sidebar.classList.remove('open'); scrim.classList.remove('show'); }

    openBtn.addEventListener('click', open);
    scrim.addEventListener('click', close);
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') close(); });

    // Close sidebar when resizing to desktop
    var mq = window.matchMedia('(min-width: 1025px)');
    mq.addEventListener('change', function (e) { if (e.matches) close(); });
})();

// Refresh button
(function () {
    var btn = document.getElementById('refreshBtn');
    if (btn) btn.addEventListener('click', function () { location.reload(); });
})();
