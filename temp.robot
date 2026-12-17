*** Settings ***
Documentation       Tests sur l'affichage de la liste des utilisateurs
Library             SeleniumLibrary
Library             String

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
${NEW USER BUTTON ID}       utilisateurs-nouveau-btn
${NOM FORM ID}      create-nom
${PRENOM FORM ID}       create-prenom
${EMAIL FORM ID}        create-email
${ROLE FORM ID}     create-role
${VALIDATION BUTTON ID}     creation-utilisateur-valider-btn
${RETOUR BUTTON ID}     creation-utilisateur-retour-btn
${MESSAGE VALIDATION ID}        creation-utilisateur-succes
${MESSAGE VALIDATION CREATION}      Utilisateur créé. Invitation non envoyée.
${EMAIL USER TEST}      toto@toto.com
${TUTEUR FORM ID}       create-tuteur
${MAITRE FORM ID}       create-maitre
${ENTREPRISE FORM ID}       create-entreprise
${PROMO FORM ID}       create-promotion
${OPTION FORM ID}       create-option
${NAISSANCE FORM ID}       create-naissance
${ENTREE FORM ID}       create-entree

*** Test Cases ***
19_Admin_creer_apprenti_avec_equipe_existante
    [Teardown]    Close Browser
    ${SUFFIXE}=    Generate Random String    8    [LOWER]
    ${EMAIL}=      Set Variable    toto.${SUFFIXE}@toto.com
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${ADMIN PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist
    Click Element       ${NEW USER BUTTON ID}
    Click Element       ${NOM FORM ID}
    Input Text     ${NOM FORM ID}     Toto
    Click Element       ${PRENOM FORM ID}
    Input Text     ${PRENOM FORM ID}     Titi
    Click Element       ${EMAIL FORM ID}
    Input Text     ${EMAIL FORM ID}     ${EMAIL}
    Select From List By Label        id=${ROLE FORM ID}    Apprenti
    Select From List By Label        id=${TUTEUR FORM ID}    tuteur tuteur
    Select From List By Label        id=${MAITRE FORM ID}    maitre maitre
    Select From List By Label        id=${ENTREPRISE FORM ID}    Tech Solutions
    Select From List By Label        id=${PROMO FORM ID}    Promotion Ingénieur 2026
    Select From List By Label        id=${OPTION FORM ID}    Informatique
    Input Text    ${NAISSANCE FORM ID}    2000-05-15
    Input Text    ${ENTREE FORM ID}       2026-09-01
    Click Button        ${VALIDATION BUTTON ID}
    Wait Until Element Contains    ${MESSAGE VALIDATION ID}    ${MESSAGE VALIDATION CREATION}    timeout=1s
    Click Button        ${RETOUR BUTTON ID}
    Wait Until Element Is Visible    id=utilisateurs-table    timeout=15s
    Wait Until Element Is Visible    xpath=//table[@id="utilisateurs-table"]/tbody/tr[contains(., "${EMAIL}")]    timeout=15s
    Page Should Contain Element      xpath=//table[@id="utilisateurs-table"]/tbody/tr[contains(., "${EMAIL}") and contains(., "Toto") and contains(., "Titi")]
    Page Should Contain Element      xpath=//table[@id="utilisateurs-table"]/tbody/tr[contains(., "${EMAIL}")]//td[@title="Apprenti" and normalize-space(.)="Apprenti"]
    ${BTN_SUPPRIMER}=    Set Variable    xpath=//table[@id="utilisateurs-table"]/tbody/tr[contains(., "${EMAIL}")]//button[@title="Supprimer"]
    Wait Until Element Is Visible    ${BTN_SUPPRIMER}    timeout=15s
    Click Element                    ${BTN_SUPPRIMER}


