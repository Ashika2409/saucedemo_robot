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

locked User Login
    [Documentation]   This is to verify if the locked out user login functioanlity is working as expected
    [tags]    Negative
    Open Browser And Maximize Window
    Login To Website    ${LOCKED_USER}    ${PASSWORD}
    Check Locked Out User Login Error Message

Wrong Password Login
    [Documentation]     This is to verify if the wrong password login functionality is working as expected
    [tags]    Negative
    Open Browser And Maximize Window
    Login To Website    ${STANDARD_USER}    ${WRONG_PASSWORD}
    Check Wrong Password User Login Error Message
    
    
