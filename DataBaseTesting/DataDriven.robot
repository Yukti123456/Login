*** Settings ***
Library     SeleniumLibrary
Resource    ../Resource/LoginResource.robot
Suite Setup      OpenMyBrowser
Suite Teardown   CloseAllBrowser
Test Template       LoginToApplication

*** Test Cases ***
Right User Empty Pwd     admin@yourstore.com        ${EMPTY}
Wrong User Wrong Pwd     Yukti@123      Yukti
*** Keywords ***
LoginToApplication
        [Arguments]     ${Username}     ${Password}
        InputUserName   ${Username}
        InputPassword   ${Password}
        LoginButton
        ErrorMessage
        LoginButton


