*** Settings ***
Library          SeleniumLibrary
Resource    ../resources/keywords.resource
*** Keywords ***
Suite Initialization
    Set Screenshot Directory    ${EXECDIR}/screenshots

Close Browser Session
    Close All Browsers

Open Browser Session
    Create Webdriver    ${Browser}
    Maximize Browser Window

Test Cleanup
    Capture Page Screenshot
    Close Browser
