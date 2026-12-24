*** Settings ***
Resource                  ../resources/common.robot
Resource                  ../resources/reusable_blocks.robot
Library                   QForce
Library                   DateTime
Library                   QWeb
Library                   FakerLibrary
Library                   String
Suite Setup               Setup Browser
Suite Teardown            End suite

*** Variables ***
${login_url}              # SHOULD BE GIVEN IN CRT VARIABLES SECTION
${username}               # SHOULD BE GIVEN IN CRT VARIABLES SECTION
${password}               # SHOULD BE GIVEN IN CRT VARIABLES SECTION

*** Test Cases ***
Account creation
    [Documentation]       Verify account is created and all the fields are entered and lastly verify all fields.
    [tags]                OBTest001
    Login to SF            # custom library to login into Sales console
    VerifyText            Accounts
    ClickText             Accounts
    ClickText             New
    ClickText             Individual Account
    ClickText             Next
    VerifyText            New Account: Individual Account

    ${Acc_name}=          FakerLibrary.Name
    TypeText              Account Name                ${Acc_name}
    ComboBox              Parent Account              Strikers
    ${Acc_num}=           Generate Random String      10                          12345678098
    TypeText              Account Number              ${Acc_num}
    ${Acc_site}=          FakerLibrary.City
    TypeText              Account Site                ${Acc_site}
    PickList              Type                        Prospect
    PickList              Industry                    ${Accounts.Industry}
    PickList              Rating                      ${Accounts.Rating}
    PickList              Ownership                   ${Accounts.Ownership}

    ${Ann_rev}=           Generate Random String      5                           9876543201
    TypeText              Annual Revenue              ${Ann_rev}
    ${phone}=             Generate Random String      10                          9876543210
    TypeText              Phone                       ${phone}
    ${Fax}=               FakerLibrary.Hostname       2
    TypeText              Fax                         ${Fax}
    ${Web}=               FakerLibrary.Url
    TypeText              Website                     ${Web}
    ${symbol}=            Generate Random String      3                           @$%^&*#
    TypeText              Ticker Symbol               ${symbol}
    ${emp}=               Generate Random String      4                           987654321
    TypeText              Employees                   ${emp}
    ${sic_code}=          Generate Random String      4                           987654321
    TypeText              SIC Code                    ${sic_code}
    ${bal}=               Generate Random String      5                           987651234
    TypeText              Balance                     ${bal}
    ClickCheckbox         Match Billing Address       On

    #********************Address information**************************
    ${bill_street}=       FakerLibrary.Street Name
    TypeText              Billing Street              ${bill_street}

    ${bill_City}=         FakerLibrary.City
    TypeText              Billing City                ${bill_City}

    ${bill_state}=        FakerLibrary.Locale
    TypeText              Billing State/Province      ${bill_state}

    ${bill_zip}=          FakerLibrary.Postcode
    TypeText              Billing Zip/Postal Code     ${bill_zip}

    ${bill_country}       FakerLibrary.Country
    TypeText              Billing Country             ${bill_country}


    #*************Additional Information*********************
    PickList              Customer Priority           ${Accounts.Customer Priority}
    PickList              SLA                         ${Accounts.SLA}
    PickList              Upsell Opportunity          ${Accounts.Upsell Opportunity}
    PickList              Active                      ${Accounts.Active}

    ${exp_date}=          Get Current Date            increment=200 days          result_format=%m/%d/%Y
    TypeText              SLA Expiration Date         ${exp_date}

    ${ser_num}=           Generate Random String      9                           9876543210
    TypeText              SLA Serial Number           ${ser_num}

    ${num_loc}=           FakerLibrary.Random Digit Above Two
    TypeText              Number of Locations         ${num_loc}

    #*************Description Information

    ${description}=       FakerLibrary.Texts
    TypeText              Description                 ${description}
    ClickText             Save                        partial_match= false

    #************Verify all fields*****************

    #--- Confirm the account was saved
    VerifyText            Account "${Acc_name}" was created.                      timeout=20
    VerifyText            ${Acc_name}
    ClickText             Details

    #--- Values Salesforce shows with thousands separators
    ${Ann_rev_shown}=     Evaluate                    '{:,}'.format(int(${Ann_rev}))
    ${emp_shown}=         Evaluate                    '{:,}'.format(int(${emp}))

    #--- SLA Expiration Date (Salesforce shows it without leading zeros)
    ${exp_date_shown}=    Convert Date                ${exp_date}                 date_format=%m/%d/%Y      result_format=%-m/%-d/%Y

    #--- Account information
    VerifyField           Account Name                ${Acc_name}
    VerifyField           Parent Account              Strikers
    VerifyField           Account Number              ${Acc_num}
    VerifyField           Account Site                ${Acc_site}
    VerifyField           Type                        Prospect
    VerifyField           Industry                    Insurance
    VerifyField           Rating                      Cold
    VerifyField           Ownership                   Private
    VerifyField           Annual Revenue              ${Ann_rev_shown}            partial_match=True
    VerifyField           Phone                       ${phone}                    partial_match=True
    VerifyField           Fax                         ${Fax}                      partial_match=True
    VerifyField           Website                     ${Web}                      partial_match=True
    VerifyField           Ticker Symbol               ${symbol}                   partial_match=True
    VerifyField           Employees                   ${emp_shown}
    VerifyField           SIC Code                    ${sic_code}

    #--- Billing address (Salesforce shows it as one combined field)
    VerifyField           Billing Address             ${bill_street}              partial_match=True
    VerifyField           Billing Address             ${bill_City}                partial_match=True
    VerifyField           Billing Address             ${bill_zip}                 partial_match=True
    VerifyField           Billing Address             ${bill_country}             partial_match=True

    #  VerifyField          Billing Address         ${bill_street} ${bill_City} ${bill_zip} ${bill_country}
    #--- Additional information
    VerifyField           Customer Priority           Low
    VerifyField           SLA                         Platinum
    VerifyField           Upsell Opportunity          No
    VerifyField           Active                      Yes
    VerifyField           SLA Expiration Date         ${exp_date}
    VerifyField           SLA Serial Number           ${ser_num}
    VerifyField           Number of Locations         ${num_loc}${EMPTY}

    ${bal_shown}=         Evaluate                    (lambda s: ','.join([s[max(0,i-2):i] for i in range(len(s)-3,0,-2)][::-1]+[s[-3:]]))(str(int('${bal}')))
    VerifyField           Balance                     ${bal_shown}                partial_match=True
    ${desc_text}=         Evaluate                    str($description[0])[:20]
    VerifyField           Description                 ${desc_text}                partial_match=True

    #**********logout to SF**************************
   Logout to SF       # custom library to logout from salesforce