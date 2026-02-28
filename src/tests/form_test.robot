*** Settings ***
Library    RobotEyes
Library    ${CURDIR}/../python_libs/browser.py
Resource   ${CURDIR}/../pages/form_page.resource

Test Setup    Open Chrome    https://demoqa.com/automation-practice-form
Test Teardown    Close Chrome

*** Test Cases ***
TC01 - Should Fill And Submit Form
    Fill Form   John    Doe    john.doe@email.com
    Select Gender
    Fill Phone    0612345678
    Submit Form
    Open Eyes
    Capture Full Screen    name=login-page
    Compare Images
    Verify Success