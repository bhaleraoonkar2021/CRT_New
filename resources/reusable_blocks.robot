*** Settings ***
Resource                      ../resources/common.robot

Library      QForce
Library      QWeb


*** Test Cases ***
Login to SF
    Appstate                  Home
    LaunchApp                 Sales

Logout to SF 
     VerifyText    ViewProfile
     ClickText    Log Out