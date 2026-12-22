*** Settings ***
Resource          ../resources/common.robot
Library                QForce



*** Variables ***
# IMPORTANT: Please read the readme.txt to understand needed variables and how to handle them!!
${BROWSER}                edge


*** Keywords ***
Login to SF
 
    

Logout to SF
    VerifyText    ViewProfile
    ClickText     Log Out