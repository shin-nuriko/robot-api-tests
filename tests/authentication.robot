*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    auth_credentials.robot
Suite Setup    Create Auth Session

*** Variables ***
${BASE_URL}    https://dummyjson.com
${INVALID_PASSWORD}    wrongpassword123

*** Test Cases ***
Login Returns HTTP 200
    [Documentation]    Verify successful login returns all expected user and token fields.
    ${payload}=    Create Dictionary    username=${USERNAME}    password=${PASSWORD}
    ${response}=    POST On Session    auth    /auth/login    json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    id
    Dictionary Should Contain Key    ${body}    username
    Dictionary Should Contain Key    ${body}    email
    Dictionary Should Contain Key    ${body}    firstName
    Dictionary Should Contain Key    ${body}    lastName
    Dictionary Should Contain Key    ${body}    gender
    Dictionary Should Contain Key    ${body}    image
    Dictionary Should Contain Key    ${body}    accessToken
    Dictionary Should Contain Key    ${body}    refreshToken

Login Fails With Invalid Password
    [Documentation]    Verify authentication fails when invalid credentials are used.
    ${payload}=    Create Dictionary    username=${USERNAME}    password=${INVALID_PASSWORD}
    ${response}=    POST On Session    auth    /auth/login    json=${payload}    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    400
    ${body}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    message

Get Current User Returns Username From Access Token
    [Documentation]    Verify /auth/me returns the expected username using access token.
    ${headers}=    Create Dictionary    Authorization=Bearer ${ACCESS_TOKEN}
    ${response}=    GET On Session    auth    /auth/me    headers=${headers}
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    username
    Should Be Equal    ${body}[username]    ${USERNAME}

*** Keywords ***
Create Auth Session
    ${headers}=    Create Dictionary    Content-Type=application/json
    Create Session    auth    ${BASE_URL}    headers=${headers}
    ${payload}=    Create Dictionary    username=${USERNAME}    password=${PASSWORD}
    ${response}=    POST On Session    auth    /auth/login    json=${payload}
    ${body}=    Set Variable    ${response.json()}
    ${access_token}=    Get From Dictionary    ${body}    accessToken
    Set Suite Variable    ${ACCESS_TOKEN}    ${access_token}
