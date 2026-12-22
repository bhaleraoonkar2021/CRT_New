*** Settings ***
Resource                      ../resources/common.robot
Resource                      ../resources/reusable_blocks.robot
Suite Setup                   Setup Browser
Suite Teardown                End suite

*** Test Cases ***
Entering A Lead
    [tags]                    Lead
    Appstate                  Home
    LaunchApp                 Sales
    ClickText                 Leads