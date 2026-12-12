const menuToggle = document.querySelector('.menu-toggle');
const navLinks = document.querySelector('.nav-links');

if (menuToggle && navLinks) {
    menuToggle.addEventListener('click', () => {
        const isOpen = navLinks.classList.toggle('is-open');
        menuToggle.classList.toggle('is-open', isOpen);
        menuToggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });

    navLinks.querySelectorAll('a').forEach((link) => {
        link.addEventListener('click', () => {
            navLinks.classList.remove('is-open');
            menuToggle.classList.remove('is-open');
            menuToggle.setAttribute('aria-expanded', 'false');
        });
    });
}

const reveals = document.querySelectorAll('.reveal');

if ('IntersectionObserver' in window) {
    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
            if (entry.isIntersecting) {
                entry.target.classList.add('is-visible');
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.18 });

    reveals.forEach((element) => observer.observe(element));
} else {
    reveals.forEach((element) => element.classList.add('is-visible'));
}

/* Scroll-linked scale del título de las salas-cover — versión cinematográfica */
const easeInOutCubic = (t) => t < 0.5
    ? 4 * t * t * t
    : 1 - Math.pow(-2 * t + 2, 3) / 2;

document.querySelectorAll('.sala-cover').forEach((cover) => {
    const title = cover.querySelector('.sala-nombre');
    if (!title) return;

    let targetScale = 1;
    let targetShift = 0;
    let currentScale = 1;
    let currentShift = 0;
    let rafId = null;

    const computeTargets = () => {
        const rect = cover.getBoundingClientRect();
        const viewportHeight = window.innerHeight;
        const sectionHeight = rect.height;
        const totalDistance = sectionHeight + viewportHeight;
        const scrolled = viewportHeight - rect.top;
        const rawProgress = Math.max(0, Math.min(1, scrolled / totalDistance));
        const eased = easeInOutCubic(rawProgress);

        targetScale = 1 + eased * 0.28;
        targetShift = -eased * 14;
    };

    const animate = () => {
        currentScale += (targetScale - currentScale) * 0.08;
        currentShift += (targetShift - currentShift) * 0.08;

        title.style.setProperty('--title-scale', currentScale.toFixed(4));
        title.style.setProperty('--title-shift', `${currentShift.toFixed(2)}px`);

        if (Math.abs(targetScale - currentScale) > 0.0005 || Math.abs(targetShift - currentShift) > 0.05) {
            rafId = requestAnimationFrame(animate);
        } else {
            rafId = null;
        }
    };

    const onScroll = () => {
        computeTargets();
        if (rafId === null) {
            rafId = requestAnimationFrame(animate);
        }
    };

    computeTargets();
    animate();
    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onScroll);
});

/* Hilo conector vertical: progreso del scroll dentro de cada sala-contenido */
document.querySelectorAll('.sala-contenido').forEach((sala) => {
    const thread = sala.querySelector('.thread-line');
    if (!thread) return;

    let targetProgress = 0;
    let currentProgress = 0;
    let rafId = null;

    const computeTarget = () => {
        const rect = sala.getBoundingClientRect();
        const viewportH = window.innerHeight;
        const scrolled = viewportH * 0.5 - rect.top;
        const totalDist = rect.height - viewportH * 0.4;
        targetProgress = Math.max(0, Math.min(1, scrolled / totalDist));
    };

    const animateThread = () => {
        currentProgress += (targetProgress - currentProgress) * 0.1;
        thread.style.setProperty('--thread-progress', currentProgress.toFixed(4));

        if (Math.abs(targetProgress - currentProgress) > 0.001) {
            rafId = requestAnimationFrame(animateThread);
        } else {
            rafId = null;
        }
    };

    const onThreadScroll = () => {
        computeTarget();
        if (rafId === null) {
            rafId = requestAnimationFrame(animateThread);
        }
    };

    computeTarget();
    animateThread();
    window.addEventListener('scroll', onThreadScroll, { passive: true });
    window.addEventListener('resize', onThreadScroll);
});

/* Parallax: imagen vs texto en cada pieza */
const piezas = document.querySelectorAll('.pieza-inmersiva');

if (piezas.length > 0) {
    const piezaStates = Array.from(piezas).map((p) => ({
        el: p,
        img: p.querySelector('.pieza-imagen'),
        text: p.querySelector('.pieza-texto'),
        targetImg: 0,
        targetText: 0,
        currentImg: 0,
        currentText: 0,
    }));

    let parallaxRaf = null;

    const computeParallax = () => {
        const viewportH = window.innerHeight;
        piezaStates.forEach((state) => {
            const rect = state.el.getBoundingClientRect();
            const centerY = rect.top + rect.height / 2;
            const fromCenter = (centerY - viewportH / 2) / viewportH;
            state.targetImg = fromCenter * 26;
            state.targetText = fromCenter * -18;
        });
    };

    const animateParallax = () => {
        let stillAnimating = false;
        piezaStates.forEach((state) => {
            state.currentImg += (state.targetImg - state.currentImg) * 0.1;
            state.currentText += (state.targetText - state.currentText) * 0.1;
            if (state.img) state.img.style.setProperty('--parallax-img', `${state.currentImg.toFixed(2)}px`);
            if (state.text) state.text.style.setProperty('--parallax-text', `${state.currentText.toFixed(2)}px`);
            if (Math.abs(state.targetImg - state.currentImg) > 0.1 || Math.abs(state.targetText - state.currentText) > 0.1) {
                stillAnimating = true;
            }
        });
        if (stillAnimating) {
            parallaxRaf = requestAnimationFrame(animateParallax);
        } else {
            parallaxRaf = null;
        }
    };

    const onParallaxScroll = () => {
        computeParallax();
        if (parallaxRaf === null) {
            parallaxRaf = requestAnimationFrame(animateParallax);
        }
    };

    computeParallax();
    animateParallax();
    window.addEventListener('scroll', onParallaxScroll, { passive: true });
    window.addEventListener('resize', onParallaxScroll);
}
