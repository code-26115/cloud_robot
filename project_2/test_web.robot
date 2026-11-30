*** Settings ***
Library    Browser

*** Test Cases ***
模擬 iphone 15 瀏覽網頁
    New Browser    chromium    headless=${False}

    ${device} =    get device    iPhone 15

    New context    &{device}

    New page    https://example.com
