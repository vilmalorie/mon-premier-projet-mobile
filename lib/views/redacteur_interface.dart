import 'package:flutter/material.dart';
import '../modele/redacteur.dart';
import '../services/database_manager.dart';

// Création de la classe RedacteurInterface qui étend de StatefulWidget
class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final DatabaseManager _dbManager = DatabaseManager();

  // Déclarer des TextEditingController pour les champs nom, prénom, email
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // Liste de rédacteurs à afficher dans l'écran
  List<Redacteur> _redacteurs = [];

  @override
  void initState() {
    super.initState(); // Appel de la méthode parente
    _chargerListe(); // Charger les données dès l'ouverture de l'écran
  }

  // Méthode asynchrone de chargement
  Future<void> _chargerListe() async {
    final donnees = await _dbManager.getAllRedacteurs();
    setState(() {
      _redacteurs = donnees;
    });
  }

  // Ajout d'un rédacteur
  Future<void> _ajouterRedacteur() async {
    if (_nomController.text.trim().isEmpty ||
        _prenomController.text.trim().isEmpty ||
        _emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs.')),
      );
      return;
    }

    final nouveauRedacteur = Redacteur(
      nom: _nomController.text.trim(),
      prenom: _prenomController.text.trim(),
      email: _emailController.text.trim(),
    );

    await _dbManager.insertRedacteur(nouveauRedacteur);
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();

    await _chargerListe();
  }

  // Méthode pour afficher la boîte de dialogue de modification
  void _modifierRedacteur(Redacteur redacteur) {
    // Pré-remplir de nouveaux contrôleurs avec les données actuelles
    final nomController = TextEditingController(text: redacteur.nom);
    final prenomController = TextEditingController(text: redacteur.prenom);
    final emailController = TextEditingController(text: redacteur.email);

    // Déclencher l'ouverture d'une boîte de dialogue
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Modifier le rédacteur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomController,
                decoration: const InputDecoration(labelText: 'Nom'),
              ),
              TextField(
                controller: prenomController,
                decoration: const InputDecoration(labelText: 'Prénom'),
              ),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
          actions: [
            // Bouton pour annuler
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            // Bouton pour valider la modification
            ElevatedButton(
              onPressed: () async {
                final redacteurModifier = Redacteur(
                  id: redacteur.id,
                  nom: nomController.text.trim(),
                  prenom: prenomController.text.trim(),
                  email: emailController.text.trim(),
                );

                await _dbManager.updateRedacteur(redacteurModifier);

                if (mounted) {
                  Navigator.pop(context); // Fermeture de la boîte de dialogue
                }

                // Rafraîchir la liste à l'écran
                await _chargerListe();
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  // Méthode de suppression avec confirmation
  void _supprimerRedacteur(int id) {
    // Boîte de dialogue de confirmation
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmation de suppression'),
          content: const Text('Voulez-vous vraiment supprimer ce rédacteur ?'),
          actions: [
            // Bouton pour annuler
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            // Bouton pour confirmer la suppression
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                // Exécution de la suppression dans SQLite
                await _dbManager.deleteRedacteur(id);

                if (mounted) {
                  Navigator.pop(context); // Fermer la boîte de dialogue
                }

                // Recharge de la liste
                await _chargerListe();
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Zone supérieure : champs de texte
          TextField(
            controller: _nomController,
            decoration: const InputDecoration(labelText: 'Nom'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _prenomController,
            decoration: const InputDecoration(labelText: 'Prénom'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 16),

          // Création du bouton d'ajout de rédacteur
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: _ajouterRedacteur,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un rédacteur'),
            ),
          ),
          const SizedBox(height: 16),

          // Afficher les rédacteurs dans un ListView.builder
          Expanded(
            child: _redacteurs.isEmpty
                ? const Center(
                    child: Text('Aucun rédacteur enregistré.'),
                  )
                : ListView.builder(
                    itemCount: _redacteurs.length,
                    itemBuilder: (context, index) {
                      final redacteur = _redacteurs[index];
                      return Card(
                        child: ListTile(
                          title: Text('${redacteur.nom} ${redacteur.prenom}'),
                          subtitle: Text(redacteur.email),
                          // Icône de modification et de suppression
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  _modifierRedacteur(redacteur);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  if (redacteur.id != null) {
                                    _supprimerRedacteur(redacteur.id!);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}