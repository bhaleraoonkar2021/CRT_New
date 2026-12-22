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

*** Test Cases ***
Account creation
    [Documentation]    Verify account is created and all the fields are entered and lastly verify all fields.
    [tags]             OBTest001
    Appstate           Home
    LaunchApp          Sales
    VerifyText         Sales
    ClickText          Leads