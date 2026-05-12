// ============================================================
// Exemple complet WLangage - Démonstrateur de syntaxe
// ============================================================

// ─── Variables globales ──────────────────────────────────────
GLOBAL g_sVersion EST UNE CHAÎNE = "1.0.0"
GLOBAL g_nMaxEssais EST UN ENTIER = 3

// ─── Classe Personne ─────────────────────────────────────────
CLASSE Personne

	PUBLIC :
		sNom   EST UNE CHAÎNE
		sEmail EST UNE CHAÎNE
		nAge   EST UN ENTIER

	PRIVÉ :
		sMotDePasse EST UNE CHAÎNE

	CONSTRUCTEUR(sN EST UNE CHAÎNE, sE EST UNE CHAÎNE, nA EST UN ENTIER)
		sNom   = sN
		sEmail = sE
		nAge   = nA
	FIN

	DESTRUCTEUR()
	FIN

	PROCÉDURE DéfinirMotDePasse(sMdp EST UNE CHAÎNE)
		sMotDePasse = sMdp
	FIN

	FONCTION EstMajeur() : BOOLÉEN
		RETOUR nAge >= 18
	FIN

	FONCTION ToString() : CHAÎNE
		RETOUR sNom + " <" + sEmail + "> (" + nAge + " ans)"
	FIN

FIN

// ─── Classe EmployéPremium (héritage) ────────────────────────
CLASSE EmployéPremium HÉRITE Personne

	PUBLIC :
		rSalaire  EST UN RÉEL
		sService  EST UNE CHAÎNE

	CONSTRUCTEUR(sN EST UNE CHAÎNE, sE EST UNE CHAÎNE, nA EST UN ENTIER, rS EST UN RÉEL)
		// Appel du constructeur parent via les attributs directs
		sNom    = sN
		sEmail  = sE
		nAge    = nA
		rSalaire = rS
	FIN

	FONCTION PrimeAnnuelle() : RÉEL
		SI rSalaire > 50000 ALORS
			RETOUR rSalaire * 0.15
		SINON SI rSalaire > 30000 ALORS
			RETOUR rSalaire * 0.10
		SINON
			RETOUR rSalaire * 0.05
		FIN
	FIN

FIN

// ─── Procédure principale ─────────────────────────────────────
PROCÉDURE Main()
	LOCAL p1 EST UN Personne = NOUVEAU Personne("Alice Martin", "alice@example.com", 28)
	LOCAL p2 EST UN Personne = NOUVEAU Personne("Bob Dupont",   "bob@example.com",   17)
	LOCAL emp EST UN EmployéPremium = NOUVEAU EmployéPremium("Claire", "claire@example.com", 35, 55000)

	// Affichage avec vérification
	AfficherPersonne(p1)
	AfficherPersonne(p2)
	Trace("Prime annuelle : " + emp.PrimeAnnuelle())

	// Boucle For classique
	LOCAL tNoms EST UN TABLEAU DE CHAÎNE
	TableauAjoute(tNoms, "Alice")
	TableauAjoute(tNoms, "Bob")
	TableauAjoute(tNoms, "Claire")

	POUR i = 1 À TableauNbEléments(tNoms)
		Trace("Nom n°" + i + " : " + tNoms[i])
	FIN

	// POUR TOUT
	LOCAL sNomCourant EST UNE CHAÎNE
	POUR TOUT sNomCourant DE tNoms
		Trace("Bonjour " + sNomCourant)
	FIN

	// Switch / Selon
	LOCAL nChoix EST UN ENTIER = 2
	SELON nChoix
		CAS 1 :
			Info("Option A")
		CAS 2, 3 :
			Info("Option B ou C")
		AUTRE CAS :
			Info("Option inconnue : " + nChoix)
	FIN

	// Try / Essaie
	ESSAIE
		LOCAL nRésultat EST UN ENTIER = DivisionSûre(10, 0)
		Trace("Résultat : " + nRésultat)
	EN CAS D'ERREUR
		Erreur("Erreur capturée : " + ErreurInfo())
	FIN ESSAIE

FIN

// ─── Procédure utilitaire ─────────────────────────────────────
PROCÉDURE AfficherPersonne(p EST UN Personne)
	LOCAL sStatut EST UNE CHAÎNE

	SI p.EstMajeur() ALORS
		sStatut = "majeur"
	SINON
		sStatut = "mineur"
	FIN

	Trace(p.ToString() + " — " + sStatut)
FIN

// ─── Fonction avec TANTQUE ────────────────────────────────────
FONCTION DivisionSûre(nA EST UN ENTIER, nB EST UN ENTIER) : RÉEL
	SI nB = 0 ALORS
		LEVE "Division par zéro !"
	FIN
	RETOUR nA / nB
FIN

// ─── Accès base de données HF Classic ────────────────────────
PROCÉDURE LireClients()
	LOCAL sFiltre EST UNE CHAÎNE = "Actif"

	SI PAS HExécuteRequêteSQL(REQ_Clients, hRequêteDéfaut,
		"SELECT * FROM Clients WHERE Statut = '" + sFiltre + "'") ALORS
		Erreur("Erreur SQL : " + HErreurInfo())
		RETOUR
	FIN

	HLitPremier(REQ_Clients)
	TANTQUE PAS HEnDehors(REQ_Clients)
		Trace(REQ_Clients.sNom + " - " + REQ_Clients.sEmail)
		HLitSuivant(REQ_Clients)
	FIN
FIN

// ─── Traitement de chaînes ────────────────────────────────────
FONCTION FormaterNom(sNom EST UNE CHAÎNE, sPrenom EST UNE CHAÎNE) : CHAÎNE
	LOCAL sNomMaj    EST UNE CHAÎNE = Majuscule(SuppEspace(sNom))
	LOCAL sPrenomFmt EST UNE CHAÎNE = Majuscule(Gauche(sPrenom, 1)) + Minuscule(Milieu(sPrenom, 2))
	RETOUR sPrenomFmt + " " + sNomMaj
FIN

// ─── Gestion de dates ─────────────────────────────────────────
PROCÉDURE ExempleDate()
	LOCAL dAujourd'hui EST UNE DATE = DateDuJour()
	LOCAL dDansUnAn    EST UNE DATE = DateAjoute(dAujourd'hui, "0001-00-00")
	LOCAL nJoursRestants EST UN ENTIER = DateDiff(dAujourd'hui, dDansUnAn)

	Trace("Aujourd'hui : " + DateVersChaine(dAujourd'hui, "JJ/MM/AAAA"))
	Trace("Dans un an  : " + DateVersChaine(dDansUnAn, "JJ/MM/AAAA"))
	Trace("Jours restants : " + nJoursRestants)
FIN
