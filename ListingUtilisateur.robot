*** Settings ***
Documentation       Tests sur l'affichage de la liste des utilisateurs
Library             SeleniumLibrary

*** Variables ***
${BROWSER}     ff
${LOGIN URL}     http://localhost:8080
${ADMIN EMAIL}      admin@admin.com
${ADMIN PASSWORD}      admin
${COORDINATRICE EMAIL}      coordinatrice@coordinatrice.com
${COORDINATRICE PASSWORD}      coordinatrice
${ID INPUT}     //*[@id="email"]
${PASSWORD INPUT}     //*[@id="password"]
${CONNECTION BUTTON}     css=button.login-button
${MENU USERLIST ID}     menu-lien-userlist
${PREMIERE LIGNE TABLEAU USER ID}     utilisateur-ligne-1
${BARRE RECHERCHE USER ID}     site-search

*** Test Cases ***
04_Admin_consulter_liste_utilisateur
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${ADMIN PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=5s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=5s

*** Test Cases ***
05_Coordinatrice_consulter_liste_utilisateur
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${COORDINATRICE EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${COORDINATRICE PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=5s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=5s

*** Test Cases ***
06_Coordinatrice_rechercher_utilisateur
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${COORDINATRICE EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${COORDINATRICE PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=5s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${BARRE RECHERCHE USER ID}    timeout=5s
    Click Element     ${BARRE RECHERCHE USER ID}
    Input Text     ${BARRE RECHERCHE USER ID}     apprenti
    ${nb_lignes_totales}=      Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[.//td[@title="Apprenti"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}

