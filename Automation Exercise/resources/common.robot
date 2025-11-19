*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Browser Session
    Create Webdriver    Chrome
    Maximize Browser Window

Close Browser Session
    Close All Browsers

Test Cleanup
    Capture Page Screenshot
    Close Browser