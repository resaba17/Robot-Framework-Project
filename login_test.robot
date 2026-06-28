*** Settings ***
Resource    ../resources/keywords.robot 

Suite Setup     Open Browser To Application 
Suite Teardown  Close Application 

*** Test Cases ***
Verify Login Functionality 
    Login To Application
    Verify Login Successful
    Logout From Application 