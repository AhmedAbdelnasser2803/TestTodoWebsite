*** Settings ***
Library    Browser
Suite Setup   New Browser    ${BROWSER}   ${HEADLESS}
# Test Setup    New Page     https://todomvc.com/examples/react/dist/   # navigate to website 
Test Setup    new page    ${URL}  # navigate to website
 
*** Variables ***
${URL}    https://todomvc.com/examples/react/dist/
${BROWSER}    chromium
${HEADLESS}    False 

*** Test Cases ***
simple todo 
     # alocate element and set text        
    Add Todo   do something really funny
    # take screen shoot and review it on the logs file 
    Take Screenshot    
    #that's to verfiy that the text is found on the page 
    # VAR    ${count}    1
    # Check Item Count   ${count}
    
    #that's the array of elements   
Add Alist of todo 
    VAR     @{items}   bread    butter    milk    eggs
    FOR    ${item}    IN    @{items}
        Add Todo   ${item}
    END

    close page 

*** Keywords ***
Add Todo
    [Arguments]    ${text}
    Fill Text  .new-todo  ${text}
    Press Keys  .new-todo  Enter


Check Item Count 
    [Arguments]    ${expected_count}
    Get Text      span.todo-count      equals     ${expected_count} item left!

    