*** Settings ***
Library          SeleniumLibrary
Resource    ../resources/keywords.resource
*** Keywords ***
Launch the Automation Exercise WebApp
    Go To    ${URL}
    Wait Until Page Contains    Automation Exercise

Verify Home Page Loaded
    ${title}=    Get Title
    Should Be Equal As Strings    ${title}    Automation Exercise

Click Signup or Login
    Click Element    xpath=//a[@href="/login"]
