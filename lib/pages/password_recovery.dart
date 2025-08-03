import 'dart:html';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled24/model/sqflite_helper.dart';

class PasswordRecoveryPage extends StatefulWidget {
  static const routeName = '/password-recovery-page';
  const PasswordRecoveryPage({super.key});

  void showSucceessDialog(BuildContext context){
    showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: const Text('Новый пароль'),
        content: const Text('Пароль обновлен'),
        actions: [
          TextButton(onPressed: (){
            Navigator.of(context).pop();
            Navigator.of(context).pop();
          }, child: const Text('Ok',
            style: TextStyle(color: Colors.tealAccent),)
          )
        ],
      );
    });
  }

  @override
  State<PasswordRecoveryPage> createState() => _PasswordRecoveryPageState();
}

class _PasswordRecoveryPageState extends State<PasswordRecoveryPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();

  bool _userExists = false;

  void _checkUserExists() async {
    String username = _usernameController.text.trim();
    bool userExists = await SqfliteHelper().checkUserExists(username);
    setState(() {
      _userExists = userExists;
    });
  }

  void _updatePassword() async {
    String username = _usernameController.text.trim();
    String newPassword = _newPasswordController.text.trim();
    await SqfliteHelper().updatePassword(username, newPassword);

    widget.showSucceessDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        centerTitle: true,
        title: const Text('Восстановление пароля'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 5,),
              Container(width: 210,
              height: 210,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/13.jpg'),
                fit: BoxFit.cover)
              ),
              ),
              const SizedBox(height: 30,),
              TextField(
                controller: _usernameController,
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
                  labelText: 'Введите логин',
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
              const SizedBox(height: 5,),
              Container(
                margin: const EdgeInsets.all(25),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.tealAccent,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: TextButton(
                  onPressed: _checkUserExists,
                  child: const Text('Проверить логин', style: TextStyle(fontSize: 16, color: Colors.white),),
                ),
              ),
              const SizedBox(height: 5,),
              if (_userExists) ...[
                TextField(
                  controller: _newPasswordController,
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
                    labelText: 'Введите новый логин',
                    labelStyle: const TextStyle(
                      color: Colors.tealAccent,
                    ),
                    suffixIcon: const Icon(
                      Icons.key_sharp,
                      color: Colors.tealAccent,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                  ),
                ),
                  obscureText: true,
                ),
                const SizedBox(height: 5,),
                Container(
                  margin: const EdgeInsets.all(25),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.tealAccent,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextButton(
                    onPressed: _updatePassword,
                    child: const Text(
                      'Обновить пароль',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                )
              ]
            ],
          ),
        ),
      ),
    );
  }
}
