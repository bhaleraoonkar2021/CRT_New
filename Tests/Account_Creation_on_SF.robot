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
${login_url}
${username}
${password}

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
    
    ${Acc_name}    Generate Random String     asdfghjkl
    TypeText     Account Name        ${Acc_name} 


