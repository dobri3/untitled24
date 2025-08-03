import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled24/model/sqflite_helper.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/home-page';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _newUsernameController = TextEditingController();
  String _loggedInUsername = '';

  @override
  void initState(){
    super.initState();
    _loadLoggedInUsername();
  }

  Future<void> _loadLoggedInUsername() async {
    String? loggedInUsername = await SqfliteHelper().getLoggedInUsername();
    setState(() {
      _loggedInUsername = loggedInUsername ?? '';
    });
  }

  void showEditUsernameDialog(BuildContext context) {
    showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: const Text('Изменение логина'),
        content: TextField(
          controller: _newUsernameController,
          decoration: InputDecoration(
              focusColor: Colors.tealAccent,
              filled: true,
              fillColor: Colors.white,
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.tealAccent,
                ),
              ),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.teal,
                ),
              ),
              labelText: 'Новый логин',
              labelStyle: const TextStyle(
                color: Colors.tealAccent,
              ),
              suffixIcon: const Icon(
                Icons.person_2_outlined,
                color: Colors.tealAccent,
              ),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30)
              )
          ),
        ),
        actions: [
          TextButton(onPressed: () async {
            String newUsername = _newUsernameController.text.trim();
            await SqfliteHelper().updateUsername(newUsername);
            _loadLoggedInUsername();
            Navigator.of(context).pop();
          }, child: const Text('НЕТ', style: TextStyle(color: Colors.tealAccent),))
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        centerTitle: true,
        title: const Text('Привет'),
        automaticallyImplyLeading: false,
      ),
        body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(16),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    const SizedBox(height: 10,),
    Container(
    width: 210,
    height: 210,
    decoration: const BoxDecoration(
    image: DecorationImage(image: AssetImage('assets/images/13.jpg'),
    fit: BoxFit.cover)
    ),
    ),
      const SizedBox(height: 30,),
      Text('Ваш логин $_loggedInUsername', style: TextStyle(color: Colors.tealAccent, fontSize: 18),),
      const SizedBox(height: 5,),
      Container(
        margin: const EdgeInsets.all(25),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.tealAccent,
          borderRadius: BorderRadius.circular(5),
        ),
        child: TextButton(
          onPressed: ()=> showEditUsernameDialog(context),
          child: const Text(
            'Изменить логин',
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    ],
        ),
    ),
        ),
    );
  }
}
