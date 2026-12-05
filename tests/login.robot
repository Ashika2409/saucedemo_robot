*** Settings ***
Resource    ../resources/common.resource
Resource    ../resources/pages/login_page.resource
Test Setup    Open Browser And Maximize Window
Test Teardown    Close Browser

*** Test Cases ***

Valid Login
    [Documentation]    This test case is to verify the valid login functionality of the application.
    [Tags]    Smoke    
    Open Browser And Maximize Window
    Login To Website    ${STANDARD_USER}    ${PASSWORD}
    Check Login Successful
    
    
