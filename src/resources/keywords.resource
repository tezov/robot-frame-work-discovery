*** Settings ***
Documentation     External Keyword Resource File - Business Actions

Library    SeleniumLibrary
Library    ../python_libs/utils.py
Library    ../python_libs/browser.py

*** Keywords ***
Open Application
    [Arguments]    ${arg_url}
    Open Chrome    ${arg_url}

Close Application
    Close Chrome

Check User Age
    [Documentation]    Check if user is adult using Python logic

    [Arguments]    ${arg_age}

    ${is_adult}=    Is Adult    ${arg_age}
    RETURN    ${is_adult}

Add Two Numbers Using Python
    [Documentation]    Use Python utility function to add numbers

    [Arguments]    ${arg_a}    ${arg_b}

    ${sum}=    Add Numbers    ${arg_a}    ${arg_b}
    RETURN    ${sum}