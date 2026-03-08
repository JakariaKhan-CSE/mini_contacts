import 'package:flutter/material.dart';
import 'package:mini_contacts/feature/data/model/contact_model.dart';
import 'package:mini_contacts/feature/screen/add_contact.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAF9F6),
      appBar: AppBar(title: Text('Contact List'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddContact()));
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: contactList.length,
        itemBuilder: (context, index) {
          final data = contactList[index];

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text(
                  data.Name[0],
                  style: TextStyle(color: Colors.white),
                ),
              ),
              title: Text(data.Name),
              subtitle: Text(data.phone),
            ),
          );
        },
      ),
    );
  }
}
