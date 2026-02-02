*** Settings ***
Library    SeleniumLibrary
Library    DataDriver    file=${DEV_TD}${/}forex_data.xlsx    sheet_name=${SHEET_NAME}
Library    ../Resources/CustomKeywords/utils.py
Resource   ../Resources/forex_keywords.resource

Test Template    Forex Flow
Test Setup       Open Browser To App
Test Teardown    Close the app


*** Variables ***
${DEV_TD}       ${CURDIR}${/}..${/}TestData
${SHEET_NAME}   Sheet1


*** Keywords ***
Forex Flow
    [Arguments]    ${TC_ID}

    ${forex}=    Fetch Testdata By Id
    ...    ${DEV_TD}${/}forex_data.xlsx
    ...    ${SHEET_NAME}
    ...    ${TC_ID}

    ${my_dict}=    Create Dict With Dot Access    ${forex}
    Log To Console    ${my_dict}

    Minimize The Login and Bot PopUp and Click On Forex Icon
    Enter Pincode Currency Mode of Forex and Amount    ${my_dict}
    Verify the input values for Pincode Currency Mode and Amount    ${my_dict}
    Add Country and Enter Date                         ${my_dict}


*** Test Cases ***
Forex Flow With Data    ${TC_ID}
