/* Line icons used by index.html and app.html.
   In HTML write <i data-icon="home"></i>, in JavaScript write icon('home'). */
const ICONS={
home:'<path d="M3 11l9-8 9 8v10h-6v-6H9v6H3z" fill="currentColor"/>',
grid:'<rect x="4" y="4" width="6.5" height="6.5" rx="1.5"/><rect x="13.5" y="4" width="6.5" height="6.5" rx="1.5"/><rect x="4" y="13.5" width="6.5" height="6.5" rx="1.5"/><rect x="13.5" y="13.5" width="6.5" height="6.5" rx="1.5"/>',
folder:'<rect x="3.5" y="7" width="17" height="13" rx="2.5"/><path d="M7 7V4.5h10V7M10 11h4"/>',
heart:'<path d="M12 20S3.5 15 3.5 9A4.6 4.6 0 0 1 12 6.6 4.6 4.6 0 0 1 20.5 9c0 6-8.5 11-8.5 11z"/>',
heartfull:'<path d="M12 20S3.5 15 3.5 9A4.6 4.6 0 0 1 12 6.6 4.6 4.6 0 0 1 20.5 9c0 6-8.5 11-8.5 11z" fill="currentColor"/>',
chat:'<path d="M4 5h16v12H10l-4 3.5V17H4z"/><path d="M8 9.5h8M8 12.7h5"/>',
search:'<circle cx="11" cy="11" r="6.5"/><path d="M16 16l4.5 4.5"/>',
right:'<path d="M4 12h16M14 6l6 6-6 6"/>',
left:'<path d="M20 12H4M10 6l-6 6 6 6"/>',
back:'<path d="M14.5 5.5L8 12l6.5 6.5"/>',
up:'<path d="M6 18L18 6M8 6h10v10"/>',
play:'<path d="M8 5v14l11-7z" fill="currentColor"/>',
plus:'<path d="M12 5v14M5 12h14"/>',
building:'<path d="M3 21h18M5 21V9h5v12M10 21V3h5v18M15 21v-9h4v9M12.5 7v0M12.5 11v0M12.5 15v0M7.5 13v0M7.5 17v0"/>',
people:'<circle cx="12" cy="8" r="3.5"/><path d="M5.5 20c0-4 2.5-6.5 6.5-6.5s6.5 2.5 6.5 6.5"/><path d="M6 11.5A2.8 2.8 0 1 1 7 6M18 11.5A2.8 2.8 0 1 0 17 6M2.5 17c0-1.8.8-3 2.2-3.6M21.5 17c0-1.8-.8-3-2.2-3.6"/>',
globe:'<circle cx="12" cy="12" r="8.5"/><path d="M3.5 12h17M12 3.5c5 5 5 12 0 17c-5-5-5-12 0-17z"/>',
person:'<circle cx="12" cy="7.5" r="4" fill="currentColor"/><path d="M4.5 20.5c0-4.5 3-7 7.5-7s7.5 2.5 7.5 7z" fill="currentColor"/>',
compass:'<circle cx="12" cy="12" r="9" fill="currentColor"/><path d="M16 8l-2.5 5.5L8 16l2.5-5.5z" fill="var(--hole,#0d111f)" stroke="none"/>',
sliders:'<path d="M4 7h9M17 7h3M4 17h3M11 17h9"/><circle cx="15" cy="7" r="2"/><circle cx="9" cy="17" r="2"/>',
pin:'<path d="M12 21s-7-5.5-7-11a7 7 0 0 1 14 0c0 5.5-7 11-7 11z" fill="currentColor"/><circle cx="12" cy="10" r="2.5" fill="var(--hole,#fff)" stroke="none"/>',
star:'<path d="M12 3l2.7 5.7 6.3.8-4.6 4.3 1.2 6.2L12 17l-5.6 3 1.2-6.2L3 9.5l6.3-.8z" fill="currentColor"/>',
bus:'<rect x="5" y="4" width="14" height="13" rx="2.5"/><path d="M5 11.5h14M8 17v2.5M16 17v2.5M8.5 14.3v0M15.5 14.3v0"/>',
gym:'<path d="M8.5 12h7M6 7.5v9M3.5 9.5v5M18 7.5v9M20.5 9.5v5M8.5 8.5v7M15.5 8.5v7"/>',
shop:'<path d="M5.5 8h13l1 12.5h-15zM9 10.5V7a3 3 0 0 1 6 0v3.5"/>',
wallet:'<rect x="3.5" y="6" width="17" height="13" rx="2.5"/><path d="M3.5 10h17M16 14.5h1.5"/>',
calendar:'<rect x="4" y="5" width="16" height="15.5" rx="2"/><path d="M4 10h16M8 3v4M16 3v4"/>',
eye:'<path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z"/><circle cx="12" cy="12" r="3"/>',
edit:'<path d="M4 20l1-4.5L16 4.5l3.5 3.5L8.5 19z"/><path d="M13 20h7"/>',
trend:'<path d="M3 17l6-6 4 4 8-8M15 7h6v6"/>',
share:'<circle cx="6" cy="12" r="2.5"/><circle cx="17" cy="6" r="2.5"/><circle cx="17" cy="18" r="2.5"/><path d="M8.2 10.8l6.6-3.6M8.2 13.2l6.6 3.6"/>',
compare:'<path d="M4 8h15M15 4l4 4-4 4M20 16H5M9 12l-4 4 4 4"/>',
speaker:'<path d="M4 9.5v5h4l9 5v-15l-9 5z" fill="currentColor"/><path d="M8 14.5V20M20 10v4"/>',
down:'<path d="M6 9l6 6 6-6"/>',
check:'<path d="M5 12.5l4.5 4.5L19 7.5"/>',
tool:'<path d="M14.5 6.5a4 4 0 0 1 5-1L17 8l1 1 2.5-2.5a4 4 0 0 1-5.5 5L8 18.5 5.5 16l7-7a4 4 0 0 1 2-2.5z"/>',
shield:'<path d="M12 3l8 3.5V12c0 5-3.5 8-8 9.5C7.5 20 4 17 4 12V6.5z"/><path d="M8.5 12l2.5 2.5 4.5-4.5"/>',
mail:'<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6 9-6"/>',
phone:'<path d="M5 4h4l2 5-3 2a11 11 0 0 0 5 5l2-3 5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 6a2 2 0 0 1 2-2"/>',
out:'<path d="M10 4H4v16h6M9 12h11M16 8l4 4-4 4"/>'
};

function icon(name){
 return `<svg class="ico" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${ICONS[name]}</svg>`;
}

/* Fill every <i data-icon="..."> that is already in the page */
document.querySelectorAll('[data-icon]').forEach(el=>el.innerHTML=icon(el.dataset.icon));
