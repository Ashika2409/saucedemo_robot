*** Settings ***
Resource         ../resources/common.resource
Test Setup       Open Browser And Maximize Window
Test Teardown    Close Browser
Test Template    Login Should Show Error


*** Test Cases ***                USERNAME            PASSWORD                ERROR_MESSAGE
Locked Out User                   ${LOCKED_USER}      ${PASSWORD}             locked out
Wrong Password                    ${STANDARD_USER}    ${WRONG_PASSWORD}       do not match
Empty Username                    ${EMPTY}            ${PASSWORD}             Username is required
Empty Password                    ${STANDARD_USER}    ${EMPTY}                Password is required

*** Keywords ***
Login Should Show Error
    [Arguments]    ${USERNAME}    ${PASSWORD}    ${ERROR_MESSAGE}
    Login To Website    ${USERNAME}    ${PASSWORD}
    Wait Until Element is Visible    xpath=//h3[@data-test='error']    5s
    Element Should Contain    xpath=//h3[@data-test='error']    ${ERROR_MESSAGE}

