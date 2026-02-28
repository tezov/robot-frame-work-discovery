*** Settings ***
Library    ${CURDIR}/../python_libs/browser.py
Resource   ${CURDIR}/../pages/form_page.resource

Suite Setup    Open Chrome    https://demoqa.com/automation-practice-form
Suite Teardown    Close Chrome

*** Test Cases ***
TC01 - Should Fill And Submit Form
    Fill Form   John    Doe    john.doe@email.com
    Select Gender
    Fill Phone    0612345678
    Submit Form
    Capture Page Screenshot
    Verify Success