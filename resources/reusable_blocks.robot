*** Settings ***
Resource          ../resources/common.robot
Library                QForce
Library                DateTime
Library                QWeb
Library                FakerLibrary
Library                String



*** Test Cases ***
Login to SF
    Appstate      Home
    LaunchApp     Sales

Logout to SF 
    VerifyText    ViewProfile
    ClickText     Log Out