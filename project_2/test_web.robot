*** Settings ***
Library    Browser

*** Variables ***
${Headless}    ${False}

*** Test Cases ***
模擬 iphone 15 瀏覽網頁
    New Browser    chromium    headless=${Headless}

    ${device} =    get device    iPhone 15

    New context    &{device}
    
    # New page    https://example.com
      New page    https://practicetestautomation.com/practice-test-login/  #多加
    # Get Title    ==    Example Domain
    Fill Secret    id=username    %{CAD_1201}  #多加
