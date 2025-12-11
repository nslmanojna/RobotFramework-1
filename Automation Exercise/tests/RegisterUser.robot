#Test Case 1: Register User
#1. Launch browser
#2. Navigate to url 'http://automationexercise.com'
#3. Verify that home page is visible successfully
#4. Click on 'Signup / Login' button
#5. Verify 'New User Signup!' is visible
#6. Enter name and email address
#7. Click 'Signup' button
#8. Verify that 'ENTER ACCOUNT INFORMATION' is visible
#9. Fill details: Title, Name, Email, Password, Date of birth
#10. Select checkbox 'Sign up for our newsletter!'
#11. Select checkbox 'Receive special offers from our partners!'
#12. Fill details: First name, Last name, Company, Address, Address2,
#Country, State, City, Zipcode, Mobile Number
#13. Click 'Create Account button'
#14. Verify that 'ACCOUNT CREATED!' is visible
#15. Click 'Continue' button
#16. Verify that 'Logged in as username' is visible
#17. Click 'Delete Account' button
#18. Verify that 'ACCOUNT DELETED!' is visible and click 'Continue' button

*** Settings ***
Documentation    Test suite for Automation Exercise website
Library          SeleniumLibrary

Resource    ../resources/configuration.resource
Resource    ../resources/home_page.robot
Resource    ../resources/login_signup_page.robot
Resource    ../resources/signup_page.robot
#Resource    ../resources/account_page.robot
#Resource    ../variables/user_variables.robot

Suite Setup       Suite Initialization
Suite Teardown    Close Browser Session

Test Setup    Open Browser Session
Test Teardown     Test Cleanup

*** Test Cases ***
Register User
    Launch the Automation Exercise WebApp
    Verify Home Page Loaded
    Click Signup or Login
    Verify Signup Page Visible
    Fill the New User Signup! form and submit
    Verify signup page is loaded
    Fill the required details in Account Information Form
