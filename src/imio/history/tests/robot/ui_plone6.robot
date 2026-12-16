*** Settings ***
Documentation  Plone 6 Classic UI keywords.
...            Selectors checked on Plone 6.1 (collective.contact.contactlist, imio.history) and 6.2 (imio.history).
Resource  plone/app/robotframework/selenium.robot
Resource  plone/app/robotframework/keywords.robot
Library  Remote  ${PLONE_URL}/RobotRemote


*** Variables ***
${MODAL}  css=.modal-dialog
# loading spinner of pat-plone-modal
${SPINNER}  css=.spinner-border
${ERROR_PAGE_TEXT}  there seems to be an error
${NOT_FOUND_TEXT}  This page does not seem to exist


*** Keywords ***
Log in with the login form
    [Documentation]  Real login (creates the user folder), unlike autologin
    [Arguments]  ${username}  ${password}
    Disable autologin
    Go to  ${PLONE_URL}/login
    Input text  css=#__ac_name  ${username}
    Input password  css=#__ac_password  ${password}
    # pat-validation disables the button while the required fields are being filled
    Wait until page contains element  css=#buttons-login:not(.disabled)
    Click button  css=#buttons-login
    Wait until page contains element  css=#personaltools-menulink

Click the content action
    [Documentation]  Item of the Actions menu (object_buttons), by action id
    [Arguments]  ${action_id}
    Click element  css=#plone-contentmenu-actions > a
    Wait until element is visible  css=#plone-contentmenu-actions-${action_id}
    Click element  css=#plone-contentmenu-actions-${action_id}

The content action is available
    [Arguments]  ${action_id}  ${expected}=${True}
    Click element  css=#plone-contentmenu-actions > a
    Wait until element is visible  css=#plone-contentmenu-actions ul
    Run keyword if  ${expected}
    ...  Page should contain element  css=#plone-contentmenu-actions-${action_id}
    ...  ELSE  Page should not contain element  css=#plone-contentmenu-actions-${action_id}

Open the add menu
    Click element  css=#plone-contentmenu-factories > a
    Wait until element is visible  css=#plone-contentmenu-factories ul

The personal action links to
    [Documentation]  Item of the user menu (user actions), by action id
    [Arguments]  ${action_id}  ${url}
    Element attribute value should be  css=#personaltools-${action_id}  href  ${url}

The personal action is not available
    [Arguments]  ${action_id}
    Page should not contain element  css=#personaltools-${action_id}

The modal is open
    [Documentation]  Modal showing a form
    Wait until element is visible  ${MODAL} form

Modal element
    [Documentation]  Locator of the element with this id inside the modal
    ...              (an argument starting with # would be a robot comment)
    [Arguments]  ${id}
    [Return]  ${MODAL} [id="${id}"]

Save the modal
    Click button  css=.modal-footer #form-buttons-save

Cancel the modal
    Click button  css=.modal-footer #form-buttons-cancel

The modal is closed
    Wait until page does not contain element  ${MODAL}

Click inside the modal
    [Documentation]  On an element of the modal that is neither a link nor a button
    [Arguments]  ${selector}
    Click element  ${MODAL} ${selector}

Click outside the modal
    [Documentation]  On the darkened page around the dialog (.modal covers the page)
    Execute javascript  document.querySelector('.modal').click()

The modal stays open
    Run keyword and expect error  *
    ...  Wait until page does not contain element  ${MODAL}  timeout=1s

The spinner is shown
    Element should be visible  ${SPINNER}

The spinner is hidden
    Element should not be visible  ${SPINNER}

The browser restores the page from its back-forward cache
    [Documentation]  pageshow event of a restored page, simulated: WebDriver doesn't use the cache
    Execute javascript  window.dispatchEvent(new PageTransitionEvent('pageshow', {persisted: true}))

The status message contains
    [Arguments]  ${text}
    Wait until element contains  css=.portalMessage  ${text}

The page is not an error
    Page should not contain  ${ERROR_PAGE_TEXT}

The page is not found
    Page should contain  ${NOT_FOUND_TEXT}

The edit link is not available
    Page should not contain element  css=#contentview-edit

Change the state with a comment
    [Documentation]  State form (content_status_history), as the "Advanced..." item of the state menu
    [Arguments]  ${url}  ${transition}  ${comment}
    Go to  ${url}/content_status_history
    Input text  css=#comment  ${comment}
    Select radio button  workflow_action  ${transition}
    Click button  css=input[name="form.button.Publish"]
    The status message contains  Item state changed

Edit the title
    [Documentation]  Edit form of a Dexterity Document
    [Arguments]  ${url}  ${title}
    Go to  ${url}/edit
    Input text  css=#form-widgets-IDublinCore-title  ${title}
    Click button  css=#form-buttons-save
    The status message contains  Changes saved

The history is shown
    [Documentation]  The History link of the byline opens @@contenthistorypopup in a modal
    Wait until element is visible  ${MODAL} th.history-action
