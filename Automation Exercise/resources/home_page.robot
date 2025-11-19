*** Keywords ***
Open Home Page
    Go To    ${URL}
    Wait Until Page Contains    Automation Exercise

Verify Home Page Loaded
    ${title}=    Get Title
    Should Be Equal As Strings    ${title}    Automation Exercise

Click Signup Login
    Click Element    xpath=//a[@href="/login"]
