*** Settings ***
Library    Browser
Suite Setup   New Browser    chromium   No   

*** Test Cases ***
simple todo 
    # navigate to website 
    new page  https://todomvc.com/examples/react/dist/
     # alocate element and set text        
    Fill Text  .new-todo  do somthing really funny
    # press enter key 
    Press Keys  .new-todo  Enter
    # take screen shoot and review it on the logs file 
    Take Screenshot    
    Get Text  span.todo-count      equals     1 item left!
    Take Screenshot
    close page 
    