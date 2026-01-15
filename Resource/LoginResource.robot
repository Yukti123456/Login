*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${Login_URl}        https://admin-demo.nopcommerce.com
${BROWSER}          chrome

*** Keywords ***
OpenMyBrowser
        Open Browser    ${Login_URl}    ${BROWSER}
        Maximize Browser Window

CloseAllBrowser
        Close Browser

InputUserName
        [Arguments]     ${Username}
        Input Text      xpath://input[@id='Email']      ${Username}

InputPassword
        [Arguments]     ${Password}
        Input Text      id:Password    ${Password}

LoginButton
        Click Button    xpath://button[@class="button-1 login-button"]
        
Logout
        Click Link     Logout
ErrorMessage
        Page Should Contain    Login was unsuccessful. Please correct the errors and try again.
ValidSuccessful
        Page Should Contain    Dashboard

