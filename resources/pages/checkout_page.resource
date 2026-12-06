*** Settings ***
Library     SeleniumLibrary

*** Keywords ***
Click On Checkout Button
    Click Button        id=checkout

Fill Checkout Details
    [Arguments]    ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
    Page Title Should Be    Checkout: Your Information
    Input Text    id=first-name    ${FIRST_NAME}
    Input Text    id=last-name    ${LAST_NAME}
    Input Text    id=postal-code    ${POSTAL_CODE}
    Click Button    id=continue

Finish Order
    Wait Until Element is Visible    id=finish    5s
    Click Button        id=finish

Order Should Be Complete
    Wait Until Element is Visible    css=.complete-header      5s
    Element Text Should Be            css=.complete-header    Thank you for your order!