import 'package:flutter/material.dart';
import 'package:mini_contacts/feature/screen/contact_screen.dart';
import 'package:mini_contacts/feature/service/local_storage.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ContactScreen(),
    );
  }
}
