*** Settings ***
Library    RequestsLibrary
Library    Collections
Suite Setup    Create API Session

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Get Posts Returns HTTP 200
    [Documentation]    Basic API smoke test.
    ${response}=    GET On Session    api    /posts
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    ${count}=    Get Length    ${body}
    Should Be True    ${count} > 0

Get Posts Contains UserId Field
    [Documentation]    Verify each post object includes the userId field.
    ${response}=    GET On Session    api    /posts
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    ${first_post}=    Get From List    ${body}    0
    Dictionary Should Contain Key    ${first_post}    userId

Get Posts Returns At Least One Record
    [Documentation]    Verify the posts endpoint returns at least one data item.
    ${response}=    GET On Session    api    /posts
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    ${count}=    Get Length    ${body}
    Should Be True    ${count} > 0

*** Keywords ***
Create API Session
    Create Session    api    ${BASE_URL}
