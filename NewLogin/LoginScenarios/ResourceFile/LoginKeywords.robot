*** Settings ***
Library    SeleniumLibrary
Resource   LoginVariable.robot


*** Keywords ***
Open Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=username    10s

Go Back To Login Page
    Sleep    ${WAIT}
    Go To    ${URL}
    Wait Until Element Is Visible    id=username    10s

Login Scenario
    [Arguments]    ${username}    ${password}    ${expected_msg}
    Wait Until Element Is Visible    id=username    10s
    Input Text     id=username    ${username}
    Sleep  ${WAIT}
    Input Text     id=password    ${password}
    Sleep    ${WAIT}
    Click Button   id=submit
    Wait Until Page Contains    ${expected_msg}    10s
    Sleep    ${WAIT}