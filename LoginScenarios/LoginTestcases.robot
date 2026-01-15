*** Settings ***
Library    SeleniumLibrary
Test Template    Login Scenario
Suite Setup      Open Login Page
Test Teardown    Go Back To Login Page
Suite Teardown   Close Browser
Resource         ResourceFile/LoginKeywords.robot


*** Test Cases ***
Valid Login          student     Password123     Logged In Successfully
Invalid Username     incorrectUser   Password123     Your username is invalid!
Invalid Password     student     incorrectPassword    Your password is invalid!
Invalid Both         incorrectUser   incorrectPassword      Your username is invalid!
Empty Credentials    ${EMPTY}    ${EMPTY}        Your username is invalid!
