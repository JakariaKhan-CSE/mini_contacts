import 'dart:convert';

import 'package:mini_contacts/feature/data/model/contact_model.dart';

import 'local_storage.dart';

class ContactStorage {
  final LocalStorage storage = LocalStorage();

  Future<List<ContactModel>> index() async {
    await storage.open('miniapp');
    final res = await storage.getString('miniapp', 'contact');
    if (res != null) {
      return List<ContactModel>.from(
          jsonDecode(res).map((x) => ContactModel.fromMap(x)));
    }
    return [];
  }

  Future<void> store(ContactModel contact) async {
    final box = await storage.open('miniapp');
// print(box.toMap());
    final response = await storage.getString('miniapp', 'contact') ?? '[]';
    final List<dynamic> list = jsonDecode(response);

    // Convert the list of maps to a list of ProductModel
    final List<ContactModel> contacts = list.map((item) =>
        ContactModel.fromMap(item)).toList();

    // If the product does not exist, add it to the list
    contacts.add(contact);
    // Convert the list of ProductModel back to a list of maps
    final List<Map<String, dynamic>> updatedList = contacts.map((p) => p.toMap()).toList();

    // Convert the list of maps to a JSON string
    final String str = jsonEncode(updatedList);

    // Store the updated list back in the database
    await storage.store('miniapp', 'contact', str);
  }
  Future<void> delete(int index) async {
    await storage.open('miniapp');
    final response = await storage.getString('miniapp', 'contact') ?? '[]';
    final List list = jsonDecode(response);

    // Remove the item at the specified index
    if (index >= 0 && index < list.length) {
      list.removeAt(index);
    }

    // Save the updated list back to storage
    final String updatedStr = jsonEncode(list);
    await storage.store('miniapp', 'contact', updatedStr);
  }
}