*** Settings ***
Library      SeleniumLibrary
Variables    ../variables/qa.py

# *** Variables ***
# ${URL}    https://www.saucedemo.com/
# ${BROWSER}    Chrome
# ${USERNAME}    standard_user
# ${PASSWORD}    secret_sauce


*** Keywords ***
Open Browser And Maximize Window
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login To Website
    [Arguments]    ${USERNAME}    ${PASSWORD}
    Input Text    id:user-name    ${USERNAME}
    Input Password    id:password     ${PASSWORD}
    Click Button  id:login-button

Add First Item To Cart
    Click Button    xpath=(//button[text()='Add to cart'])[1]

Check Login Successful
    Wait Until Element is Visible    xpath=//span[text()='Products']

