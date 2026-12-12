*** Settings ***
Documentation  Keywords to construct steps (fill a field with fake data, etc.)
Resource  ${ROOT}/Resources/Main.robot

*** Keywords ***
############# FAKE LIBRARY #############
Enter Email To "${value}"
    [Documentation]    Writes a fake email on the element "value" of dict_register.
    ...    The value is saved in ${email} for later validations.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${email}=    FakerLibrary.Free Email
    Set Test Variable    ${email}
    Write    ${dict_register}[${value}]    ${email}

Enter Password To "${value}"
    [Documentation]    Writes a fake password on the element "value" of dict_register.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${password}=    FakerLibrary.Password    length=12
    Set Test Variable    ${password}
    Write Password    ${dict_register}[${value}]    ${password}

Enter Name To "${value}"
    [Documentation]    Writes a fake first name on the element "value" of dict_register.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${first_name}=    FakerLibrary.First Name
    Set Test Variable    ${first_name}
    Write    ${dict_register}[${value}]    ${first_name}

Enter Surname To "${value}"
    [Documentation]    Writes a fake last name on the element "value" of dict_register.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${last_name}=    FakerLibrary.Last Name
    Set Test Variable    ${last_name}
    Write    ${dict_register}[${value}]    ${last_name}

Enter Postal Code To "${value}"
    [Documentation]    Writes a fake postal code on the element "value" of dict_register.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${postal}=    FakerLibrary.Postcode
    Set Test Variable    ${postal}
    Write    ${dict_register}[${value}]    ${postal}

Enter Phone Number To "${value}"
    [Documentation]    Writes a fake phone number on the element "value" of dict_register.
    ...
    ...    *Input Arguments:*
    ...    | *Name*    | *Description* |
    ...    | value    | key of dict_register |
    ...
    ${phone}=    FakerLibrary.Msisdn
    Set Test Variable    ${phone}
    Write    ${dict_register}[${value}]    ${phone}
