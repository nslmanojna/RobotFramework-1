*** Settings ***
Documentation    Test suite for Automation Exercise website
Library          SeleniumLibrary

Resource    ../resources/common.robot
Resource    ../resources/home_page.robot
Resource    ../resources/login_page.robot
Resource    ../resources/account_page.robot
Resource    ../variables/user_variables.robot
#Resource    ../../keywords.resource

Suite Setup       Suite Initialization
Suite Teardown    Close Browser Session

Test Setup    Open Browser Session
Test Teardown     Test Cleanup

*** Keywords ***
Suite Initialization
    Set Screenshot Directory    ${EXECDIR}/screenshots

*** Test Cases ***

Open Website Successfully
    Open Home Page
    Verify Home Page Loaded

Valid Login Test
    Open Home Page
    Verify Home Page Loaded
    Click Signup Login
    Verify Login Page Visible
    Login With Valid Credentials
    Verify Logged In As User

Delete User Account
    Open Home Page
    Verify Home Page Loaded
    Click Signup Login
    Verify Login Page Visible
    Login With Valid Credentials
    Verify Logged In As User
    Click Delete Account
    Verify Account Deleted
    Click Continue
