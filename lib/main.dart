import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppLexicale());
}

class MonAppLexicale extends StatelessWidget {
  const MonAppLexicale({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const PageAnalyse(),
    );
  }
}

class PageAnalyse extends StatefulWidget {
  const PageAnalyse({super.key});

  @override
  State<PageAnalyse> createState() => _PageAnalyseState();
}

class _PageAnalyseState extends State<PageAnalyse> {
  // 1. Contrôleur pour récupérer le texte saisi par l'utilisateur
  final TextEditingController _controller = TextEditingController();

  // 2. Variable pour stocker le résultat à afficher
  String _resultat = "Entrez un mot ci-dessus";

  // 3. "Mini Base de Données" (Clé = Le mot, Valeur = Infos) pour le MVP
  final Map<String, String> _dictionnaire = {
    "maison": "Féminin, Singulier",
    "maisons": "Féminin, Pluriel",
    "chat": "Masculin, Singulier",
    "chats": "Masculin, Pluriel",
    "voiture": "Féminin, Singulier",
    "ordinateur": "Masculin, Singulier",
    "souris": "Féminin, Singulier (Invariable)",
    "cheval": "Masculin, Singulier",
    "chevaux": "Masculin, Pluriel",
  };

  // 4. La fonction qui fait le travail
  void _analyserLeMot() {
    // On nettoie l'entrée (minuscule + enlever les espaces autour)
    String motSaisi = _controller.text.trim().toLowerCase();

    setState(() {
      if (motSaisi.isEmpty) {
        _resultat = "Veuillez écrire un mot.";
        return;
      }

      // On cherche dans le dictionnaire
      if (_dictionnaire.containsKey(motSaisi)) {
        _resultat = "Le mot '$motSaisi' est :\n${_dictionnaire[motSaisi]}";
      } else {
        // Logique de secours (simple déduction si le mot n'est pas connu)
        // C'est imparfait mais ça rend l'app un peu plus intelligente
        String deduction = "Inconnu dans la base.";
        
        if (motSaisi.endsWith('s') || motSaisi.endsWith('x')) {
          deduction += "\nMais il semble être au Pluriel.";
        } else {
          deduction += "\nIl semble être au Singulier.";
        }
        _resultat = deduction;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Le Grammairien")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Champ de saisie
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Entrez un mot français",
                hintText: "Ex: maison, chats...",
              ),
            ),
            const SizedBox(height: 20),
            
            // Bouton d'action
            ElevatedButton(
              onPressed: _analyserLeMot, // Appelle la fonction
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text("Vérifier", style: TextStyle(fontSize: 18)),
            ),
            
            const SizedBox(height: 40),
            
            // Affichage du résultat
            Container(
              padding: const EdgeInsets.all(15),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.indigo.shade100),
              ),
              child: Text(
                _resultat,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}