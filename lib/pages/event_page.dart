import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:petitcoin/models/event_model.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  @override
  Widget build(BuildContext context) {

    Future<void> showEventDetailsDialog(Event eventData) async {
      return showDialog<void>(
        context: context,
        barrierDismissible: false, // user must tap button!
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Conférence ${eventData.speaker}'),
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  Image.asset('assets/images/${eventData.avatar}.jpg', height: 120),
                  Text('Titre: ${eventData.subject}'),
                  Text('Speaker: ${eventData.speaker}'),
                  Text('Date: ${DateFormat.yMd().add_Hm().format(eventData.timestamp.toDate())}'),
                ],
              ),
            ),
            actions: <Widget>[
              ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.calendar_month),
                  label: Text("Ajouter au calendier")
              ),
              SizedBox(width: 10),
              TextButton(
                child: const Text('Fermer'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    return Center(
        child: StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Events").orderBy('date').snapshots(),
          builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            }
            if (!snapshot.hasData)  {
              return Text('Aucun connférence');
            }

            List<Event> events = [];
            snapshot.data!.docs.forEach((data) {
              events.add(Event.fromData(data));
            });

            return ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                final avatar = event.avatar;
                final speaker = event.speaker;

                final Timestamp timestamp = event.timestamp;
                final String date = DateFormat.yMd().add_jm().format(timestamp.toDate());
                
                final subject = event.subject;
                return Card(
                  child: ListTile(
                    leading: Image.asset("assets/images/$avatar.jpg"),
                    title: Text('$speaker ($date)'),
                    subtitle: Text('$subject'),
                    trailing: IconButton(
                        onPressed: () { showEventDetailsDialog(event); },
                        icon: Icon(Icons.info)
                    ),
                  ),
                );
              },
            );
          },
        )
    );
  }
}
