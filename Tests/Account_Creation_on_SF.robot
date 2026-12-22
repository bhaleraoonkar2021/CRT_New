*** Settings ***
Resource               ../resources/common.robot
Resource               ../resources/reusable_blocks.robot
Library                QForce
Library                DateTime
Library                QWeb
Library                FakerLibrary
Library                String
Suite Setup            Setup Browser
Suite Teardown         End suite

*** Variables ***
${login_url}           # SHOULD BE GIVEN IN CRT VARIABLES SECTION
${username}            # SHOULD BE GIVEN IN CRT VARIABLES SECTION
${password}            # SHOULD BE GIVEN IN CRT VARIABLES SECTION

*** Test Cases ***
Account creation
    [Documentation]    Verify account is created and all the fields are entered and lastly verify all fields.
    [tags]             OBTest001
    Appstate           Home
    LaunchApp          Sales
    VerifyText         Sales
    VerifyText         Accounts
    ClickText          Accounts
    ClickText          New
    ClickText          Individual Account
    ClickText          Next
    VerifyText         New Account: Individual Account

    ${Acc_name}=       FakerLibrary.Name
    TypeText           Account Name                ${Acc_name}

    ComboBox           Parent Account              Strikers

    ${Acc_num}=        Generate Random String      10                    12345678098
    TypeText           Account Number              ${Acc_num}
    ${Acc_site}=       FakerLibrary.City
    TypeText           Account Site                ${Acc_site}
    PickList           Type                        Prospect
    PickList           Industry                    Insurance
    PickList           Rating                      Cold
    PickList           Ownership                   Private

    ${Ann_rev}=        Generate Random String      5                     9876543201
    TypeText           Annual Revenue              ${Ann_rev}
    ${phone}=          FakerLibrary.Phone Number
    TypeText           Phone                       ${phone}
    ${Fax}=            FakerLibrary.Hostname       2
    TypeText           Fax                         ${Fax}

    ${Web}=            FakerLibrary.Url
    TypeText           Website                     ${Web}

    ${symbol}=         Generate Random String      3                     @$%^&*#
    TypeText           Ticker Symbol               ${symbol}

    ${emp}=            Generate Random String      4                     987654321
    TypeText           Employees                   ${emp}

    ${sic_code}=       Generate Random String      4                     987654321
    TypeText           SIC Code                    ${sic_code}

    ${bal}=            Generate Random String      6                     0987651234
    TypeText           Balance                     ${bal}

    ClickCheckbox      Match Billing Address       On

    #********************Address information**************************
    ${bill_street}=    FakerLibrary.Street Name
    TypeText           Billing Street              ${bill_street}

    ${bill_City}=      FakerLibrary.City
    TypeText           Billing City                ${bill_City}

    ${bill_state}=     FakerLibrary.Locale
    TypeText           Billing State/Province      ${bill_state}

    ${bill_zip}=       FakerLibrary.Postcode
    TypeText           Billing Zip/Postal Code     ${bill_zip}

    ${bill_country}    FakerLibrary.Country
    TypeText           Billing Country             ${bill_country}


    #*************Additional Information*********************
    PickList           Customer Priority           Low
    PickList           SLA                         Platinum
    PickList           Upsell Opportunity          No
    PickList           Active                      Yes

    ${exp_date}=       Get Current Date            increment=200 days    result_format=%m/%d/%Y
    TypeText           SLA Expiration Date         ${exp_date}

    ${ser_num}=        Generate Random String      9                     9876543210
    TypeText           SLA Serial Number           ${ser_num}

    ${num_loc}=        FakerLibrary.Random Digit Above Two
    TypeText           Number of Locations         ${num_loc}

    #*************Description Information

    ${description}=     FakerLibrary.Texts
    TypeText              Description          ${description} 