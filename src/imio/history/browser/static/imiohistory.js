// onRender of the history modal (pat-plone-modal), so it behaves like the Plone 4 overlay
function imioHistoryModalRendered(modal) {
    // with loadLinksWithinModal false, every click inside the modal reaches its wrapper,
    // whose handler closes the modal and cancels the click (the revert form is not submitted);
    // fixed in mockup by https://github.com/plone/mockup/pull/1677, remove once released
    // a click outside still closes it, the .modal element handles it
    modal.$modal.on("click", (event) => event.stopPropagation());
    // a link of the history shows the spinner then leaves the page: Firefox restores the
    // page with the spinner when going back
    window.addEventListener("pageshow", (event) => {
        if (event.persisted) {
            modal.loading.hide();
        }
    });
}
