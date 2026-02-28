*** Settings ***
Documentation     Test Scenarios File

Resource    ../resources/keywords.resource
Variables   ../resources/variables.py

*** Test Cases ***
TC01 - Should Open Application
    [Tags]    smoke    ui

    Open Application    ${BASE_URL}
    Sleep   1
    Close Application

TC03 - Should Validate User Age
    [Tags]    logic

    ${is_adult}=    Check User Age    25
    Should Be True    ${is_adult}

TC04 - Should Add Two Numbers
    [Tags]    python    math

    ${result}=    Add Two Numbers Using Python    5    10
    Should Be Equal As Integers    ${result}    15