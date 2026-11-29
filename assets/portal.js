const portalNav = document.querySelector('.gp-nav');
const portalMenu = document.querySelector('.gp-menu-toggle');

if (portalNav && portalMenu) {
    portalMenu.hidden = false;
    portalNav.classList.add('gp-nav-enhanced');
    portalMenu.addEventListener('click', () => {
        const open = portalMenu.getAttribute('aria-expanded') === 'true';
        portalMenu.setAttribute('aria-expanded', String(!open));
        portalNav.classList.toggle('gp-nav-open', !open);
    });
    portalNav.addEventListener('click', (event) => {
        if (event.target.closest('a')) {
            portalMenu.setAttribute('aria-expanded', 'false');
            portalNav.classList.remove('gp-nav-open');
        }
    });
}
