*** Settings ***
Documentation     Test suite for Automation Exercise website
Library    SeleniumLibrary
Resource          keywords.resource
#*** Variables ***
#${url}         https://automationexercise.com/
#${email}       testuser9793@mailinator.com
#${password}    Password@123
#${username}    TestUser9793
*** Test Cases ***
Open Chrome And Navigate To AutomationExercise
    Create Webdriver    ${Browser}
    Go To    ${url}
    Maximize Browser Window
    Wait Until Page Contains    Automation Exercise
    ${pagetitle}=    Get Title
    Should Be Equal As Strings    ${pagetitle}    Automation Exercise
    Close Browser

Valid login to AutomationExercise
#Test Case 2: Login User with correct email and password
#1. Launch browser
#2. Navigate to url 'http://automationexercise.com'
#3. Verify that home page is visible successfully
#4. Click on 'Signup / Login' button
#5. Verify 'Login to your account' is visible
#6. Enter correct email address and password
#7. Click 'login' button
#8. Verify that 'Logged in as username' is visible
#9. Click 'Delete Account' button
#10. Verify that 'ACCOUNT DELETED!' is visible
#Test Data: testuser9791@mailinator.com/Password@123
    Create Webdriver    Chrome
    Go To    ${url}
    Maximize Browser Window
    Wait Until Page Contains    Automation Exercise
    ${pagetitle}=    Get Title
    Should Be Equal As Strings    ${pagetitle}    Automation Exercise
    Click Link    Signup / Login
    Page Should Contain    Login to your account
    Input Text    xpath=//input[@data-qa="login-email"]    ${email}
    Input Password    xpath=//input[@data-qa="login-password"]    ${password}
    Click Button    Login
    Page Should Contain    Logged in as ${USERNAME}
    Close Browser

Delete User
    Create Webdriver    Chrome
    Go To    ${url}
    Maximize Browser Window
    Wait Until Page Contains    Automation Exercise
    ${page title}=    Get Title
    Should Be Equal As Strings    ${page title}    Automation Exercise
    Click Link    Signup / Login
    Page Should Contain    Login to your account
    Input Text    xpath=//input[@data-qa="login-email"]    ${email}
    Input Password    xpath=//input[@data-qa="login-password"]    ${password}
    Click Button    Login
    Page Should Contain     Logged in as    ${username}
    Click Link     Delete Account
    Page Should Contain    Account Deleted!
    Click Link        Continue
    Close Browser

