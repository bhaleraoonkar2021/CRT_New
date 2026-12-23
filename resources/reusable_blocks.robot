*** Settings ***
Resource               ../resources/common.robot
Library                QForce



*** Variables ***
# IMPORTANT: Please read the readme.txt to understand needed variables and how to handle them!!
${BROWSER}             chrome


*** Keywords ***
Login to SF
    [Documentation]    login to the salesforce
    Appstate           Home
    VerifyText         Developer Edition
    LaunchApp          Sales
    VerifyText        Sales
    



Logout to SF
    VerifyText         ViewProfile
    ClickText          Log Out