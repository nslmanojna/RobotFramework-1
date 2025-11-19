*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Browser Session
    Create Webdriver    ${Browser}
    Maximize Browser Window

Close Browser Session
    Close All Browsers

Test Cleanup
    Capture Page Screenshot
    Close Browser