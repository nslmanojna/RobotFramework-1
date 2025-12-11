*** Settings ***
Documentation    Test suite for Automation Exercise website
Library          SeleniumLibrary
Resource    ../resources/keywords.resource

*** Keywords ***
Verify Login Page Visible
    Wait Until Page Contains    Login to your account

Verify Signup Page Visible
    Wait Until Page Contains    New User Signup!

Login With Valid Credentials
    Input Text       xpath=//input[@data-qa="login-email"]        ${USER_DETAILS.EMAIL}
    Input Password   xpath=//input[@data-qa="login-password"]     ${USER_DETAILS.PASSWORD}
    Click Element    xpath=//button[@data-qa="login-button"]

Verify Logged In As User
    Page Should Contain    Logged in as ${USER_DETAILS.USERNAME}

Fill the New User Signup! form and submit
    Input Text       xpath=//input[@data-qa="signup-name"]    ${USER_DETAILS.name}
    Input Password   xpath=//input[@data-qa="signup-email"]   ${USER_DETAILS.register_email}
    Click Element    xpath=//button[@data-qa="signup-button"]
