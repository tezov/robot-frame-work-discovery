*** Settings ***
Documentation     Robot Framework Demo - Explicit Naming + Tags

Library    Collections

Suite Setup       Log To Console    >>> Suite setup started
Suite Teardown    Log To Console    >>> Suite teardown finished
Test Setup        Log To Console    >>> Test setup
Test Teardown     Log To Console    >>> Test teardown

*** Variables ***
${USER_NAME}    John
@{FRUITS_LIST}  Apple    Banana    Orange
&{USER_INFO}    name=John    age=30

*** Test Cases ***
TC01 - Should Log Variables To Console
    [Tags]    debug    console

    Log Text Variables To Console
    Compute And Log Sum    5    5

TC02 - Should Manipulate Collections List
    [Tags]    collections    list

    Add Fruit To List    Mango
    Show Fruit List

TC03 - Should Read Dictionary Data
    [Tags]    dictionary    data

    Show User Info

TC04 - Should Demonstrate Keyword Return Value
    [Tags]    keyword    return

    ${result}=    Concatenate Text With Space    Hello    World
    Log To Console    Returned value = ${result}

TC05 - Should Call Simple Keyword
    [Tags]    keyword    basic

    Print Text Combination    Hello    World

TC06 - Temporary Test Case Example
    [Tags]    temp    demo

    Log To Console    Temporary test execution

TC07 - Should Demonstrate IF Condition
    [Tags]    logic    if

    ${age}=    Set Variable    20

    IF    ${age} >= 18
        Log To Console    User is Adult
    ELSE
        Log To Console    User is Minor
    END

TC08 - Should Demonstrate FOR Loop
    [Tags]    logic    loop

    FOR    ${fruit}    IN    @{FRUITS_LIST}
        Log To Console    Fruit = ${fruit}
    END

*** Keywords ***
Log Text Variables To Console
    Log To Console    User name = ${USER_NAME}

Compute And Log Sum
    [Arguments]    ${arg_a}    ${arg_b}

    ${sum}=    Evaluate    ${arg_a} + ${arg_b}
    Log To Console    Computed sum = ${sum}

Add Fruit To List
    [Arguments]    ${arg_fruit}

    Append To List    ${FRUITS_LIST}    ${arg_fruit}

Show Fruit List
    Log To Console    Fruits = ${FRUITS_LIST}

Show User Info
    Log To Console    User Name = ${USER_INFO.name}
    Log To Console    User Age = ${USER_INFO}[age]

Concatenate Text With Space
    [Arguments]    ${arg_text1}    ${arg_text2}

    ${result}=    Set Variable    ${arg_text1} ${arg_text2}
    RETURN    ${result}

Print Text Combination
    [Arguments]    ${arg_a}    ${arg_b}

    Log To Console    ${arg_a} + ${arg_a}