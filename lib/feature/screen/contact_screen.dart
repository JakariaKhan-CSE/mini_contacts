import 'package:flutter/material.dart';
import 'package:mini_contacts/feature/data/model/contact_model.dart';
import 'package:mini_contacts/feature/screen/add_contact.dart';
import 'package:mini_contacts/feature/service/contactStorage.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<ContactModel> contact = [];
  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    contact = await ContactStorage().index();
    setState(() {});
  }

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
      body: RefreshIndicator(
        onRefresh: () async {
          contact = await ContactStorage().index();
          setState(() {});
        },
        child: ListView.builder(
          itemCount: contact.length,
          itemBuilder: (context, index) {
            final data = contact[index];

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Text(
                    data.Name[0].toUpperCase(),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(data.Name),
                subtitle: Text(data.phone),
                trailing: IconButton(
                  onPressed: () async {
                    await ContactStorage().delete(index);

                    // 2. Update the UI list and refresh
                    setState(() {
                      contact.removeAt(index);
                    });
                  },
                  icon: Icon(Icons.delete),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
