*** Settings ***

Library    SeleniumLibrary
Variables    ../PageObjects/forex_Locators.py
Library    String
Library    ../Resources/CustomKeywords/utils.py

*** variables ***
#${close_icon}   close_IconPath
${pincode}    110034
${currency}    Euro
${Currency_option}
${amount}
${countries}
${Date}
${XLSX_path}    ../TestData/forex_data.xlsx


*** Keywords ***

Open Browser To App
    open browser    https://www.makemytrip.com/    Chrome
    set selenium speed    0.05s
    maximize browser window


Close the app
    Close Browser

Minimize The Login and Bot PopUp and Click On Forex Icon
    Wait until element is visible   ${close_IconPath}
    click element    ${close_IconPath}
    ${status}   Run Keyword And Return Status    Wait Until Element Is Visible    ${bot_close_icon}
    IF    ${status}
        Click Element    ${bot_close_icon}
    END
    Wait until element is visible   ${forex_path}
    click element    ${forex_path}
    sleep    3s

#click on forex icon
#    Wait until element is visible   ${forex_path}
#    click element    ${forex_path}

Enter Pincode Currency Mode of Forex and Amount
    [Documentation]    This will click on the from city button and enter pincode, currency, mode of forex (notes/card), and amount, then click buy
    [Arguments]    ${data}

    Wait Until Element Is Visible    ${inputFromCity_path}    10s
    Click Element                   ${inputFromCity_path}

    Input Text    ${pincode_path}    ${data.Pincode}

    Wait Until Element Is Visible    ${currency_path}
    Click Element                   ${currency_path}

    # Type currency in search box
    Wait Until Element Is Visible    ${currency_listpath}
    Input Text                       ${currency_listpath}    ${data.Currency}

    # Click the currency from results
    Wait Until Element Is Visible    xpath=//div[normalize-space()='${data.Currency}']
    Click Element                    xpath=//div[normalize-space()='${data.Currency}']

    Wait Until Element Is Visible    ${buy_path}
    Click Element                   ${buy_path}

    ${res}=    Run Keyword And Return Status
    ...        Should Be Equal As Strings
    ...        ${data.Mode}
    ...        Card

    IF    ${res}
        Wait Until Element Is Visible    ${currency_card}
        Click Element                   ${currency_card}
    ELSE
        Wait Until Element Is Visible    ${currency_notes}
        Click Element                   ${currency_notes}
    END

    Wait Until Element Is Visible    ${amount_EntryField}
    Input Text                       ${amount_EntryField}    ${data.Amount}

Add Country and Enter Date
    [Documentation]    This will add country name and then select departure date and click final continue button
    [Arguments]    ${data}

    Click Button                     ${buy_Button}
    Wait Until Element Is Visible    ${addCountry_Button}
    Click Button                     ${addCountry_Button}

    Wait Until Element Is Visible    ${select_Country}
    Click Element                   ${select_Country}

    Scroll Element Into View        ${departure_Date}
    Wait Until Element Is Visible   ${departure_Date}

    Wait Until Keyword Succeeds     5x    2s    Click Element    ${departure_Date}

    # Convert date to string
    ${date_str}=    Convert To String    ${data.Date}

    ${final_xpath}=    Replace String    ${select_Date}    %s    ${date_str}

    Wait Until Element Is Visible    ${final_xpath}
    Wait Until Element Is Enabled    ${final_xpath}
    Scroll Element Into View         ${final_xpath}
    Click Element                   ${final_xpath}

    Wait Until Element Is Visible    ${finalContinue}
    Wait Until Element Is Enabled    ${finalContinue}
    Scroll Element Into View         ${finalContinue}
    Click Element                   ${finalContinue}




#Select Currency
#    [Documentation]    This will select the currency
#    [Arguments]    ${currency}
#
#    Wait Until Element Is Visible    ${currency_path}
#    Click Element                    ${currency_path}
#
#    # Type currency in search box
#    Wait Until Element Is Visible    ${currency_listpath}
#    Input Text                       ${currency_listpath}    ${currency}
#
#    # Click the currency from results
#    Wait Until Element Is Visible    xpath=//div[normalize-space()='${currency}']
#    Click Element                    xpath=//div[normalize-space()='${currency}']

#Minimize The Bot Popup
#    ${status}   Run Keyword And Return Status    Wait Until Element Is Visible    ${bot_close_icon}
#    IF    ${status}
#        Click Element    ${bot_close_icon}
#    END

#Cick on buy button and select one option
#    [Arguments]    ${Currency_option}
#    wait until element is visible    ${buy_path}
#    click element    ${buy_path}
#    ${res}    Run Keyword And Return Status    Should Be Equal As Strings    ${Currency_option}    card
#    IF    ${res}
#        wait until element is visible    ${currency_card}
#        click element    ${currency_card}
#    ELSE
#        wait until element is visible    ${currency_notes}
#        click element    ${currency_notes}
#    END

#Enter the amount
#    [Arguments]    ${amount}
#    wait until element is visible    ${amount_EntryField}
#    input text    ${amount_EntryField}    ${amount}

#Click on buy and add country Button
#    click button    ${buy_Button}
#    wait until element is visible    ${addCountry_Button}
#    click button    ${addCountry_Button}

#Click on countries in add country option
#   # [Arguments]    ${select_Country}
#   # Select Checkbox    ${country}
#    wait until element is visible    ${select_Country}
#    click element    ${select_Country}
#    wait until element is visible    ${departure_Date}
#    Wait Until Keyword Succeeds    5x    2s    Click Element    ${departure_Date}
#    scroll element into view    ${departure_Date}
#    click element    ${departure_Date}
#
#Click on Departure date
#    [Arguments]    ${date}
#    ${final_xpath}=    Replace String    ${select_Date}    %s    ${date}
#    Wait Until Element Is Visible    ${final_xpath}
#    Wait Until Element Is Enabled    ${final_xpath}
#    Scroll Element Into View         ${final_xpath}
#    Click Element    ${final_xpath}

#click on continue button
#    Wait Until Element Is Visible    ${finalContinue}
#    Wait Until Element Is Enabled    ${finalContinue}
#    Scroll Element Into View    ${finalContinue}
#    click Element    ${finalContinue}
#
#Run Forex Flow
#    [Arguments]    ${data}
#
#    Open the app
#    set selenium speed    0.1s
#    maximize browser window
#    Click close button
#    click on forex icon
#    Minimize The Bot Popup
#    click on from city field and enter pincode    ${data}[pincode]
#    Select currency    ${data}[currency]
#    Cick on buy button and select one option    card
#    Enter the amount    ${data}[amount]
#    Click on buy and add country Button
#    Click on countries in add country option
#    Click on Departure date    ${data}[date]
#    click on continue button
#    sleep    5s
#    Close the app

Verify the input values for Pincode Currency Mode and Amount
    [Documentation]    This keyword verifies the input values for Pincode, Currency, Mode, and Amount.
    [Arguments]    ${data}

    ${pin}=    Get Text    ${verifyPincode}
    Should Be Equal As Strings    ${pin}    ${data.Pincode}

    ${inputCurrency}=    Get Text    ${verifyCurrency}
    Should Be Equal As Strings    ${inputCurrency}    ${data.Currency}

    ${inputMode}=    Get Text    ${verifyMode}
    Should Contain    ${inputMode}    ${data.Mode}

    ${inputAmount}=    Get Value    ${verifyAmount}
    ${inputAmount}=    Replace String    ${inputAmount}    ,    ${EMPTY}
    Should Be Equal As Strings    ${inputAmount}    ${data.Amount}

    ${uiINR}=    Get Value    ${verifyINRAmount}
    ${uiINR}=    Replace String    ${uiINR}    ,    ${EMPTY}
    ${uiINR}=    Convert To Number    ${uiINR}
#    Click Element    ${infoButton}
#    wait until element is visible    ${liveRate}
#    ${liveRate}    Get Value    ${liveRate}
#    ${liveRateSt}=    Replace String    ${liveRate}    LIVE Rate: ₹    ${EMPTY}
#    ${liveRateSt}=    Convert To Number    ${liveRateSt}
#    ${actualValue}=    Evaluate    ${data.Amount} * ${liveRate}
#    Should Be Equal As Numbers    ${actualValue}    ${uiINR}    1


    Click Element    ${infoButton}
    Wait Until Element Is Visible    ${liveRate}

    ${liveRateText}=    Get Text    ${liveRate}
    Log    LIVE RATE TEXT: ${liveRateText}

    Should Not Be Empty    ${liveRateText}

    # Extract only numeric value (safe)
    ${rate}=    Replace String    ${liveRateText}    LIVE Rate: ₹    ${EMPTY}
    ${rate}=    Strip String     ${rate}
    ${rate}=    Convert To Number    ${rate}

    ${actualValue}=    Evaluate    round(${data.Amount} * ${rate}, 0)
    ${uiINR}=          Evaluate    round(${uiINR}, 0)

    Should Be Equal As Numbers    ${actualValue}    ${uiINR}
    wait until element is visible    ${closeVerifyAmountButton}
    click element    ${closeVerifyAmountButton}











