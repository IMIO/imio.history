*** Settings ***
Documentation  History of a document opened from the byline. Version-independent:
...            Plone selectors are in ui_plone6.robot.
Resource  imio_history.robot
Test Setup  Open a manager browser
Test Teardown  Close all browsers


*** Test Cases ***
The History link opens the history of a published document
    Create a document
    Change the state with a comment  ${DOC_URL}  publish  Published after review
    Open the history
    The history contains the event  ${PUBLISH}  ${MANAGER}  Published after review

The History link is highlighted when the last event has a comment
    ${uid}=  Create a document
    Open the document
    The history link is not highlighted
    Change the state with a comment  ${DOC_URL}  publish  Published after review
    Open the document
    The history link is highlighted
    Fire transition  ${uid}  retract
    Open the document
    The history link is not highlighted

The history of a versionable document shows its revisions
    Create a document
    Edit the title  ${DOC_URL}  My edited document
    Open the history
    The history shows the revision  0

A click inside the history keeps it open, a click outside closes it
    Create a document
    Open the history
    Click inside the modal  th.history-action
    The modal stays open
    Click outside the modal
    The modal is closed

A revision is reverted from the history
    Create a document
    Edit the title  ${DOC_URL}  My edited document
    Open the history
    Revert to the revision  0
    The status message contains  has been reverted to revision 0

The spinner of a history link is hidden when the browser restores the page
    [Documentation]  Firefox restores the page left by a link of the history as it was, with
    ...              the spinner shown by the link. WebDriver doesn't use the back-forward cache:
    ...              the link stays on the page and the restoration is simulated.
    Create a document
    Edit the title  ${DOC_URL}  My edited document
    Open the history
    Click a revision link without leaving the page
    The spinner is shown
    The browser restores the page from its back-forward cache
    The spinner is hidden

A reviewer without the modify permission opens the history from the History link
    Create a document
    Change the state with a comment  ${DOC_URL}  publish  Published after review
    Create user  ${REVIEWER}  Reviewer  password=${REVIEWER_PASSWORD}
    Log in with the login form  ${REVIEWER}  ${REVIEWER_PASSWORD}
    Open the history
    The history contains the event  ${PUBLISH}  ${MANAGER}  Published after review
