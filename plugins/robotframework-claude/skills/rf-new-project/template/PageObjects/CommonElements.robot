*** Settings ***
Documentation  Locators shared by the whole application (header, menu, generic buttons)

*** Variables ***
${menu_button}      id=react-burger-menu-btn
${signout_button}   id=logout_sidebar_link

&{dict_click}
...  Menu=id=react-burger-menu-btn
...  Logout=id=logout_sidebar_link
...  Cart=css=.shopping_cart_link
...  Checkout=id=checkout

&{dict_pages}
...  Cart=css=.shopping_cart_link
...  Checkout=id=checkout
...  All Items=id=inventory_sidebar_link

&{dict_validations}
...  Page Title=css=.title
...  Error Message=css=[data-test="error"]
...  Cart Badge=css=.shopping_cart_badge
