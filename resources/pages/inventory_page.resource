*** Settings ***
Library     SeleniumLibrary

*** Keywords ***
Products Page Should Be Visible
    Wait Until Element is Visible    css=[data-test="title"]    5s
    Element Text Should Be           css=[data-test="title"]    Products

Add Item To Cart
    [Arguments]   ${ITEM_SLUG}
    Click Element    css=[data-test="add-to-cart-${ITEM_SLUG}"]

Cart Badge Should Show
    [Arguments]    ${count}
    Wait Until Element is Visible    css=.shopping_cart_badge    5S
    Element Text Should be           css=.shopping_cart_badge    ${count}

Open Cart
    Click Element    css=.shopping_cart_link

Logout From Shop
    Click Element                    id=react-burger-menu-btn
    Wait Until Element is Visible    id=logout_sidebar_link    5s
    Click Element                    id=logout_sidebar_link
