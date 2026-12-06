***Settings***
Library     SeleniumLibrary
Variables   ../variables/qa.py
Resource    ../resources/common.resource
Resource    ../resources/pages/inventory_page.resource
Resource    ../resources/pages/cart_page.resource
Resource    ../resources/pages/checkout_page.resource
Test Setup       Open Browser And Maximize Window
Test Teardown    Close Browser


*** Test Cases ***
Standard User Can Complete Checkout successfully
    [Documentation]        This test case verifies that a standard user can complete the checkout process successfully.
    [Tags]                 e2e    Smoke
    Login To Website       ${STANDARD_USER}    ${PASSWORD}
    Products Page Should Be Visible
    Add Item To Cart       ${ITEM_SLUG}
    Cart Badge Should Show    1
    Open Cart
    Cart Should Contain Item    ${ITEM_NAME}
    Click On Checkout Button
    Fill Checkout Details        ${FIRST_NAME}    ${LAST_NAME}    ${POSTAL_CODE}
    Finish Order
    Order Should Be Complete
    Logout from Shop
    Wait Until Element is Visible    id=login-button    5s