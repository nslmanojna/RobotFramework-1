*** Keywords ***
Click Delete Account
    Click Element    xpath=//a[@href="/delete_account"]

Verify Account Deleted
    Wait Until Page Contains    Account Deleted!

Click Continue
    Click Element    xpath=//a[contains(text(),'Continue')]
