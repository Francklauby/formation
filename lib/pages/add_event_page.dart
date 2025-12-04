import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:date_field/date_field.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {

  final _formKey = GlobalKey<FormState>(); // recuper le contenu du formulaire (utile pour les validation)

  final confNameController = TextEditingController(); // contenus des champs (pour le traitement, bdd ...)
  final speakerNameController = TextEditingController();
  String selectedConfType = 'talk';
  DateTime selectedConfDate = DateTime.now();

  @override
  void dispose() { // libération de la memoire
    super.dispose();

    confNameController.dispose();
    speakerNameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      child: Form(
        key: _formKey, // recuper le contenu du formulaire (utile pour les validation)
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Nom de Conférence',
                  hintText: 'Entrez le nom de la conférence',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tu dois compléter ce texte';
                  }
                  return null;
                },
                controller: confNameController,
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  labelText: 'Nom du speaker',
                  hintText: 'Entrez le nom du speaker',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tu dois compléter ce texte';
                  }
                  return null;
                },
                controller: speakerNameController,
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: DropdownButtonFormField(
                items: [
                  DropdownMenuItem(value: 'talk', child: Text("Talk Show")),
                  DropdownMenuItem(value: 'demo', child: Text("Démo de code")),
                  DropdownMenuItem(value: 'partner', child: Text("Partenaire"))
                ],
                initialValue: selectedConfType,
                onChanged: (value) {
                  setState(() {
                    selectedConfType = value!; // ! car pourrait etre null
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder()
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: DateTimeFormField(
                decoration: const InputDecoration(
                  hintStyle: TextStyle(color: Colors.black45),
                  errorStyle: TextStyle(color: Colors.redAccent),
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.event_note),
                  labelText: 'Entrer Date et heure',
                ),
                mode: DateTimeFieldPickerMode.dateAndTime,
                autovalidateMode: AutovalidateMode.always,
                onChanged: (DateTime? value) {
                  setState(() {
                    selectedConfDate = value!;
                  });
                },
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                  onPressed: (){
                    if (_formKey.currentState!.validate()) { // qd on presse le boutton, on lance les validators du Form
                      // si pas de pb,
                      final confName = confNameController.text; // contenu des controllers
                      final speakerName = speakerNameController.text;

                      // on mets une barre temp en bas
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Envoi en cours ..."))
                      );
                      // facultatif, on ferme le clavier
                      FocusScope.of(context).requestFocus(FocusNode());

                      // ajout dans la bdd
                      CollectionReference eventsRef = FirebaseFirestore.instance.collection("Events");
                      eventsRef.add({
                        'speaker': speakerName,
                        'date': selectedConfDate,
                        'subject': confName,
                        'avatar': 'lior'
                      });
                    }
                  },
                  child: Text("Envoyer")
              ),
            )
          ],
        ),
      ),
    );
  }
}

