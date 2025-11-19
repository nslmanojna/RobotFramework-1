*** Keywords ***
Verify Login Page Visible
    Wait Until Page Contains    Login to your account

Login With Valid Credentials
    Input Text       xpath=//input[@data-qa="login-email"]        ${EMAIL}
    Input Password   xpath=//input[@data-qa="login-password"]     ${PASSWORD}
    Click Element    xpath=//button[@data-qa="login-button"]

Verify Logged In As User
    Page Should Contain    Logged in as ${USERNAME}
