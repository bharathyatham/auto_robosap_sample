*** Settings ***
Suite Setup      Setup Test Environment
Suite Teardown   Teardown Test Environment
Resource         ../../resources/common.robot
Resource         ../../keywords/web_keywords.robot
Resource        ../../config/environments.robot

*** Test Cases ***
Homepage Loads
    [Tags]    smoke
    Open Web Browser    ${BASE_URL}
    Page Should Contain Element    css:body
    Page Should Contain Element    xpath://button[text()='Continue shopping']
    click_button     locator= xpath://button[text()='Continue shopping']    
    Close Web