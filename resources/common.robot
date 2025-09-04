*** Settings ***
Library    SeleniumLibrary
Library    SapGuiLibrary
Library    RequestsLibrary
Library    OperatingSystem
Library    DateTime
Library    Collections

*** Variables ***
${SS_DIR}      ${EXECDIR}${/}screenshots
${RESULTS}     ${EXECDIR}${/}results

*** Keywords ***
Setup Test Environment
    Create Directory    ${SS_DIR}
    Create Directory    ${RESULTS}
    Set Screenshot Directory    ${SS_DIR}

Teardown Test Environment
    Close All Browsers
