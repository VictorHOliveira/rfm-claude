*** Settings ***
Documentation   Example web suite (https://www.saucedemo.com). Replace with the real application.
Resource        ${ROOT}/Resources/Main.robot
Suite Setup     Open Application
Suite Teardown  Close Application
Test Setup      Define directory to save evidences

*** Test Cases ***
TC-001: Login with a valid user
    [Tags]  TC-001  web  smoke  login
    Go To    ${URL_Base}
    Login As "User_01"
    Verify Name Of "Page Title" Is Visible As "User_01"
    Take Evidence    products
    Logout

TC-002: Login with a locked user shows an error
    [Tags]  TC-002  web  login
    Go To    ${URL_Base}
    Login As "User_02"
    Verify if "Error Message" contains "locked out"
    Take Evidence    error

TC-003: Add an item to the cart and fill checkout information
    [Tags]  TC-003  web  cart
    Go To    ${URL_Base}
    Login As "User_01"
    Choose a "Sort" of "Price (low to high)" items
    Add "Backpack" to the cart
    Verify if "Cart Badge" contains "1"
    Navigate To "Cart"
    Click On "Checkout"
    Fill checkout information
    Take Evidence    checkout
    Logout
