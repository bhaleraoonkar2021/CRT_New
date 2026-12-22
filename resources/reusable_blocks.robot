*** Settings ***
Resource                      ../resources/common.robot
Suite Setup                   Setup Browser
Suite Teardown                End suite

*** Test Cases ***
Login to SF
    Appstate                  Home
    LaunchApp                 Sales

Logout to SF 
     VerifyText    ViewProfile
     ClickText    Log Out