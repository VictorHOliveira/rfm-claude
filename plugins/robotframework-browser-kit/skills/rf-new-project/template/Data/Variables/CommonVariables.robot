*** Settings ***
Documentation  Common variables for all the project
...            (HEADLESS and CURRENT_TIME come from run_tests.py or Resources/config_helper.py)

*** Variables ***
${URL_Base}    https://www.saucedemo.com
${URL_Api}     https://jsonplaceholder.typicode.com
${BROWSER}     chromium

&{User_01}
...  email=standard_user
...  password=secret_sauce
...  name=Products

&{User_02}
...  email=locked_out_user
...  password=secret_sauce
...  name=Epic sadface: Sorry, this user has been locked out.
