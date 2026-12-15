*** Settings ***
Library    Browser
Suite Teardown    Close Browser    ALL  # 多加

*** Variables ***
${Headless}    ${False}

*** Test Cases ***
模擬 iphone 15 瀏覽網頁
    New Browser    chromium    headless=${Headless}

    ${device} =    get device    iPhone 15

    New context    &{device}
    
    New page    https://example.com
    Get Title    ==    Example Domain
