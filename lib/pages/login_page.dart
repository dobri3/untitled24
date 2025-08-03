import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled24/model/sqflite_helper.dart';
import 'package:untitled24/pages/password_recovery.dart';
import 'package:untitled24/pages/registration_page.dart';

import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _onLoginButtonPressed({required BuildContext context}) async {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    bool isAuthenticated = await SqfliteHelper().loginUser(username, password);

    if (isAuthenticated) {
      Navigator.of(context).pushNamed(HomePage.routeName);
    } else {
      showLoginErrorDialog();
    }
  }

  void showLoginErrorDialog() {
    showDialog(context: context, builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Error"),
        content: Text('Неверное имя пользователя или пароль'),
        actions: [
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: const Text(
            'Ok',
            style: TextStyle(color: Colors.green),
          ))
        ],
      );
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent,
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        centerTitle: true,
        title: const Text('Привет'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 70,),
              Container(
                width: 120,
                height: 120,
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
                labelText: 'Логин',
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
              const SizedBox(height: 30,),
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
              const SizedBox(height: 10,),
              SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Восстановить доступ', style: TextStyle(fontSize: 16),),
                    TextButton(onPressed: (){
                      Navigator.of(context).pushNamed(PasswordRecoveryPage.routeName);
                    }, child: const Text(
                      'по логину?', style: TextStyle(fontSize: 16, color: Colors.teal),
                    ))
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(25),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.tealAccent,
              borderRadius: BorderRadius.circular(5),
            ),
            child: TextButton(
              onPressed: ()=> _onLoginButtonPressed(context: context),
              child: const Text(
                'Войти',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
              ),
              SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Нет логина?', style: TextStyle(fontSize: 18),),
                    TextButton(
                      onPressed: (){Navigator.of(context).pushNamed(RegistrationPage.routeName);},
                      child: const Text(
                        'Получить',
                        style: TextStyle(fontSize: 18, color: Colors.tealAccent),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
