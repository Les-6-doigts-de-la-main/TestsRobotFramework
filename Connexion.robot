*** Settings ***
Documentation       Tests sur le formulaire de connexion
Library             SeleniumLibrary

*** Variables ***
${BROWSER}     ff
${LOGIN URL}     http://localhost:8080
${ADMIN EMAIL}      admin@admin.com
${ADMIN PASSWORD}      admin
${ID INPUT}     //*[@id="email"]
${PASSWORD INPUT}     //*[@id="password"]
${CONNECTION BUTTON}     css=button.login-button
${HOME CONTENT ID}     accueil-page
${ERROR ID}     connexion-erreur

*** Test Cases ***
01_Connexion_reussi
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${ADMIN PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Contains    ${HOME CONTENT ID}    home    timeout=1s

02_Identifiant_inexistant
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     toto@toto.com
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     toto
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Contains    ${ERROR ID}    Email ou mot de passe incorrect    timeout=1s

03_Mot_de_passe_incorrect
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     toto
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Contains    ${ERROR ID}    Email ou mot de passe incorrect    timeout=1s