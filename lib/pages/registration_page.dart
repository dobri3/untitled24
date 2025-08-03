import 'dart:html';

import 'package:flutter/material.dart';
import 'package:untitled24/model/sqflite_helper.dart';

class RegistrationPage extends StatefulWidget {
  static const routeName = '/registration-page';
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _onRegisterButtonPressed() async {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      showErrorMessage(
        'Введите имя пользователя и пароль, пожалуйста'
      );
      return;
    }

    bool userExists = await SqfliteHelper().checkUserExists(username);
    if (userExists) {
      showErrorMessage(
          'Этот логиен уже чуществует. Выберите что-нибудь другое'
      );
      return;
    }
    
    await SqfliteHelper().registerUser((username), password);
    
    showSuccessMessage('Регистрация прошла успешно');
  }
  
  void showErrorMessage(String message){
    showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: const Text(
            'Ok',
            style: TextStyle(color: Colors.green),
          ))
        ],
      );
    });
  }
  
  void showSuccessMessage(String message){
    showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        title: const Text('Регистрация'),
        content: Text(message),
        actions: [
          TextButton(onPressed: (){
            Navigator.of(context).pop();
            Navigator.of(context).pop();
          }, child: const Text(
            'Ok',
            style: TextStyle(color: Colors.green),
          ))
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey, centerTitle: true, title: const Text('Регистрация пользователя'),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 5,),
              Container(
                width: 210,
                height: 210,
                decoration: const BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/13.jpg'), fit: BoxFit.cover)
                ),
              ),
              const SizedBox(height: 25,),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  focusColor: Colors.tealAccent,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.tealAccent
                    ),
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                        color: Colors.teal
                    ),
                  ),
                  labelText: 'Введите текст',
                  labelStyle: const TextStyle(color: Colors.teal),
                  suffixIcon: const Icon(Icons.person_2_outlined, color: Colors.tealAccent,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30)
                  )
                ),
              ),
              const SizedBox(height: 10,),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                    focusColor: Colors.tealAccent,
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.tealAccent
                      ),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.teal
                      ),
                    ),
                    labelText: 'Введите пароль',
                    labelStyle: const TextStyle(color: Colors.teal),
                    suffixIcon: const Icon(Icons.key_sharp, color: Colors.tealAccent,),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30)
                    ),
                ),
                obscureText: true,
              ),
              const SizedBox(height: 20,),
              Container(
                margin: const EdgeInsets.all(25),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(5)
                ),
                child: TextButton(
                  onPressed: _onRegisterButtonPressed,
                  child: const Text(
                    'Зарегистрироваться',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
