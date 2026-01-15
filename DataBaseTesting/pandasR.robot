*** Settings ***
Library    ../Resource/learn_pandas.py

*** Test Cases ***

Validate Student Marks
    ${result}=    Validate Marks    Resource/Data1.xlsx
    Should Be True    ${result}
    Log to console    ${result}
