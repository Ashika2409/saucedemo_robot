*** Settings ***
Library     SeleniumLibrary

*** Keywords ***
Cart Should Contain Item
    [Arguments]    ${Item_Slug}
    Wait Until Element is Visible    css=.inventory_item_name    5s
    Element Text Should Be            css=.inventory_item_name    ${Item_Slug}

Proceed To Checkout
    Click Button        id="checkout"
