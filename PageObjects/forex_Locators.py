close_IconPath = '//span[@data-cy="closeModal"]'
forex_path ='//li[@class="menu_Forex"]'

inputFromCity_path = '//div[@class="sc-be91b02f-1 iWSwUv"]'
pincode_path = '//div[@class="sc-61426e08-4 SUDWm"]//child::input'
verifyPincode='(//p[@typography="labelSmallW1"])[2]'
currency_path = '//div[@class="sc-fee2d5d5-1 ebfCkO"]'
currency_listpath = '//input[@class="sc-c38834c4-1 jBPFPQ"]'
verifyCurrency='//p[normalize-space()="CURRENCY"]/following-sibling::p[@typography="large30"]'

bot_close_icon = "//img[contains(@src,'close-icon.png')]//parent::div"

buy_path = '//div[@class="sc-5ef66fa7-2 ehUoHg"]'
currency_card = '//div[@class="sc-5ef66fa7-4 kEFFLg"]'
currency_notes = '//div[@class="sc-5ef66fa7-3 vbwRi"]//child::p[contains(normalize-space(),"Genuine")]'
verifyMode='//p[@typography="medium"]'

amount_EntryField = '//input[@class="sc-f244a537-0 haJlCg"]'
buy_Button = '//button[@class="sc-ff0b9c23-0 hLMnkC sc-738e24ea-2 gwySPD"]'
verifyAmount=  '//p[normalize-space()="FOREX AMOUNT"]/parent::div//input'

addCountry_Button = '//button[@class="sc-99cb2240-0 gAJOmk"]'
country = "//p[normalize-space()='${countries}']/preceding-sibling::label/input[@type='checkbox']"
select_Country = '//div[@class="sc-27f99fc3-6 hKdvjl"]//child::button'
departure_Date = '//span[text()="DEPARTURE DATE"]//parent::p//parent::div'
select_Date = "//div[@role='gridcell' and @aria-label='%s']"
finalContinue = '//button[@class="sc-ff0b9c23-0 kenbVO sc-b2dc2812-1 cfJxKX"]'

verifyINRAmount='//p[text()="INR AMOUNT"]//following::input[@placeholder="Enter Amount" and @type="text"]'
infoButton = '//div[@id="offer-persuasion"]//child::img[@alt="image-tag" and @width="20px"]'
liveRate='//div[starts-with(normalize-space(),"LIVE Rate")]'
closeVerifyAmountButton='//div[@data-testid="OFFER_PERSUASION_BOTTOMSHEET"]//child::img[@width="32px"]'