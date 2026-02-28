*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${FIRST_NAME}   id=firstName
${LAST_NAME}    id=lastName
${EMAIL}        id=userEmail
${GENDER_MALE}       xpath=//label[text()='Male']
${PHONE}        id=userNumber
${SUBMIT}       id=submit

*** Keywords ***
Fill Form
    [Arguments]    ${arg_name}    ${arg_last_name}    ${arg_email}
    Input Text    ${FIRST_NAME}    ${arg_name}
    Input Text    ${LAST_NAME}     ${arg_last_name}
    Input Text    ${EMAIL}         ${arg_email}

Select Gender
    Click Element    ${GENDER_MALE}

Fill Phone
    [Arguments]    ${arg_phone}
    Input Text    ${PHONE}    ${arg_phone}

Submit Form
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    Sleep    1
    Click Button    ${SUBMIT}
    Sleep    1

Verify Success
    Wait Until Element Is Visible    id=example-modal-sizes-title-lg    10s
    Element Text Should Be    id=example-modal-sizes-title-lg    Thanks for submitting the form
    Sleep   1