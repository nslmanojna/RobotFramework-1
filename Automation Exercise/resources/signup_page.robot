*** Settings ***
Documentation    Test suite for Automation Exercise website
Library          SeleniumLibrary
Resource    ../resources/keywords.resource

*** Keywords ***
Verify signup page is loaded
    Title Should Be    Automation Exercise - Signup
    Page Should Contain    Enter Account Information

Fill the required details in Account Information Form
    Select Radio Button    title    Mr
    ${signup_name}=     Get Value    id=name
    ${signup_email}=     Get Value   id=email
    Should Be Equal As Strings    ${USER_DETAILS.name}    ${signup_name}
    Should Be Equal As Strings    ${USER_DETAILS.register_email}    ${signup_email}
    Input Password    id=password    ${USER_DETAILS.PASSWORD}
    Select From List By Label    id=days   Day
    Select From List By Label    id=months   Month
    Select From List By Label    id=years   Year
    Select Checkbox    id=newsletter    
    Select Checkbox    id=optin

Fill the required details in Address Information Form






