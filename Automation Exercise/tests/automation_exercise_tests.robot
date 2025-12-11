*** Settings ***
Documentation    Test suite for Automation Exercise website
Library          SeleniumLibrary
Resource    ../resources/configuration.resource
Resource    ../resources/home_page.robot
Resource    ../resources/login_signup_page.robot
Resource    ../resources/account_page.robot

Suite Setup       Suite Initialization
Suite Teardown    Close Browser Session

Test Setup    Open Browser Session
Test Teardown     Test Cleanup

*** Test Cases ***
Open Web application Successfully
    Launch the Automation Exercise WebApp
    Verify Home Page Loaded

Valid Login Test
    Launch the Automation Exercise WebApp
    Verify Home Page Loaded
    Click Signup or Login
    Verify Login Page Visible
    Login With Valid Credentials
    Verify Logged In As User

Delete User Account
    Launch the Automation Exercise WebApp
    Verify Home Page Loaded
    Click Signup or Login
    Verify Login Page Visible
    Login With Valid Credentials
    Verify Logged In As User
    Click Delete Account
    Verify Account Deleted
    Click Continue
