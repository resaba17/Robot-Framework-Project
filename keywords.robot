*** Settings ***
Library     SeleniumLibrary
Resource    Variables.robot 
Resource    locators.robot

*** Keywords ***
Open Browser To Application   
    Open Browser    ${URL}  ${BROWSER}  
    Maximize Browser Window
    
Login To Application
    Input Text  ${USERNAME_FIELD}   ${USERNAME}
    Input Password  ${PASSWORD_FIELD}   ${PASSWORD}
    Click Button    ${LOGIN_BUTTON} 

Verify Login Successful
    Wait Until Element Is Visible   ${HOME_PAGE}    10s
Logout From Application
    Click Button    ${LOGOUT_BUTTON}
Close Application 
    Close Browser    
