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
${FILTRE ROLE ID}       role
${FILTRE PROMO ID}      promotion
${FILTRE JOURNAL ID}        journal
${LIGNES UTILISATEURS}     xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")]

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
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s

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
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s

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
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${BARRE RECHERCHE USER ID}    timeout=15s
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s
    Click Element     ${BARRE RECHERCHE USER ID}
    Input Text     ${BARRE RECHERCHE USER ID}     apprenti
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Apprenti"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}

*** Test Cases ***
07_Admin_rechercher_utilisateur
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${ADMIN PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist
    Wait Until Element Is Visible    id=${BARRE RECHERCHE USER ID}    timeout=15s
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s
    Click Element     ${BARRE RECHERCHE USER ID}
    Input Text     ${BARRE RECHERCHE USER ID}     apprenti
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Apprenti"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}

*** Test Cases ***
08_Coordinatrice_filtrer_utilisateur_plusieurs_criteres
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${COORDINATRICE EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${COORDINATRICE PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist

    # Filtre par roles
    Wait Until Element Is Visible    id=${FILTRE ROLE ID}    timeout=15s
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s
    Select From List By Label        id=${FILTRE ROLE ID}    Apprenti
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Apprenti"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE ROLE ID}    Tous les rôles
    
    # Filtre par promotion
    Wait Until Element Is Visible    id=${FILTRE PROMO ID}    timeout=15s
    Select From List By Label        id=${FILTRE PROMO ID}    Promotion Ingénieur 2026
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Promotion Ingénieur 2026"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE PROMO ID}    Toutes les promotions

    # Filtre statut de journal
    Wait Until Element Is Visible    id=${FILTRE JOURNAL ID}    timeout=15s
    Select From List By Label        id=${FILTRE JOURNAL ID}    Actif
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Actif"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE JOURNAL ID}    Tous les statuts du journal

*** Test Cases ***
09_Admin_filtrer_utilisateur_plusieurs_criteres
    [Teardown]    Close Browser
    Open Browser     ${LOGIN URL}     ${BROWSER}
    Maximize Browser Window
    Click Element     ${ID INPUT}
    Input Text     name=email     ${ADMIN EMAIL}
    Click Element     ${PASSWORD INPUT}
    Input Text     name=password     ${ADMIN PASSWORD}
    Click Button    ${CONNECTION BUTTON}
    Wait Until Element Is Visible    id=${MENU USERLIST ID}    timeout=15s
    Click Link    id=menu-lien-userlist

    # Filtre par roles
    Wait Until Element Is Visible    id=${FILTRE ROLE ID}    timeout=15s
    Wait Until Element Is Visible    id=${PREMIERE LIGNE TABLEAU USER ID}    timeout=15s
    Select From List By Label        id=${FILTRE ROLE ID}    Apprenti
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Apprenti"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE ROLE ID}    Tous les rôles
    
    # Filtre par promotion
    Wait Until Element Is Visible    id=${FILTRE PROMO ID}    timeout=15s
    Select From List By Label        id=${FILTRE PROMO ID}    Promotion Ingénieur 2026
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Promotion Ingénieur 2026"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE PROMO ID}    Toutes les promotions

    # Filtre statut de journal
    Wait Until Element Is Visible    id=${FILTRE JOURNAL ID}    timeout=15s
    Select From List By Label        id=${FILTRE JOURNAL ID}    Actif
    ${nb_lignes_totales}=      Get Element Count    ${LIGNES UTILISATEURS}
    ${nb_lignes_apprentis}=    Get Element Count    xpath=//table[@id="utilisateurs-table"]/tbody/tr[starts-with(@id, "utilisateur-ligne-")][.//td[@title="Actif"]]
    Should Be True    ${nb_lignes_totales} > 0
    Should Be Equal As Integers    ${nb_lignes_totales}    ${nb_lignes_apprentis}
    Select From List By Label        id=${FILTRE JOURNAL ID}    Tous les statuts du journal