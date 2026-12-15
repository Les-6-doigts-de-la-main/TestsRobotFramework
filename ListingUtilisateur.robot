*** Settings ***
Documentation       Tests sur l'affichage de la liste des utilisateurs
Library             SeleniumLibrary

*** Variables ***
${BROWSER}     ff
${LOGIN URL}     http://localhost:8080
${ID INPUT}     //*[@id="email"]
${PASSWORD INPUT}     //*[@id="password"]
${CONNECTION BUTTON}     css=button.login-button

*** Test Cases ***
Admin_consulter_liste_utilisateur
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     admin@admin.com
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     admin
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=menu-lien-userlist    timeout=5s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=utilisateur-ligne-1    timeout=5s