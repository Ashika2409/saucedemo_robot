*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${URL}    https://www.saucedemo.com/

*** Keywords ***
Check Locked Out User Login Error Message
    Wait Until Element is Visible    xpath=//h3[@data-test='error']    5s
    Element Should Contain    xpath=//h3[@data-test='error']    locked out

Check Wrong Password User Login Error Message
    Wait Until Element is Visible    xpath=//h3[@data-test='error']    5s
    Element Should Contain    xpath=//h3[@data-test='error']    do not match