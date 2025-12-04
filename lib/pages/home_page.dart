import 'package:flutter/material.dart';
import 'event_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Le petit coin",
            style: TextStyle(fontSize: 32, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 28),
          const Text(
            "Mise en relation entre particuliers et professionnels",
            style: TextStyle(fontSize: 24),
            textAlign: TextAlign.center,
          ),
          Padding(padding: EdgeInsets.only(top: 20)),
          /*ElevatedButton.icon(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.green),
              padding: WidgetStatePropertyAll(EdgeInsets.all(20)),
            ),
            onPressed: () {
              Navigator.push(
                  context,
                  PageRouteBuilder(
                      pageBuilder: (_, __, ___) => EventPage()
                  )
              );
            },
            label: const Text(
              "Afficher le planning",
              style: TextStyle(fontSize: 20),
            ),
            icon: Icon(Icons.calendar_month),
          ),*/
        ],
      ),
    );
  }
}