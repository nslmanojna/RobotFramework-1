#*** Variables ***
#${URL}            https://automationexercise.com/
#${EMAIL}          testuser9791@mailinator.com
#${PASSWORD}       Password@123
#${USERNAME}       TestUser9791
#${Browser}        Chrome
#${name}           Testuser9792
#${register_email}   testuser9792@mailinator.com

*** Variables ***
${URL}    URL=https://automationexercise.com/
${Browser}        Chrome
&{USER_DETAILS}
...    EMAIL=testuser9791@mailinator.com
...    PASSWORD=Password@123
...    USERNAME=TestUser9791
...    name=Testuser9792
...    register_email=testuser9792@mailinator.com