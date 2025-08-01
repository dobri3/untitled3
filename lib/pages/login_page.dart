
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formkey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController firstname = TextEditingController();
  bool togglevisibilty = false;

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: const Text('Aaa'),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('assets/1.jpg'),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        enabled: true,
                        controller: emailcontroller,
                        decoration: InputDecoration(
                            focusColor: Colors.black,
                            filled: true,
                            fillColor: Colors.white,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide: const BorderSide(color: Colors
                                    .black)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(300),
                                borderSide: const BorderSide(color: Colors
                                    .black)
                            ),
                            hintText: "Введите имя",
                            labelText: "Введите имя",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30))),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        enabled: true,
                        validator: (value) {
                          if (value!.isEmpty ||
                              !RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w]{2,4}")
                                  .hasMatch(value)) {
                            return 'Введите корректно';
                          } else {
                            return null;
                          }
                        },
                        controller: emailcontroller,
                        decoration: InputDecoration(
                            focusColor: Colors.black,
                            filled: true,
                            fillColor: Colors.white,
                            focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(100),
                                borderSide: const BorderSide(color: Colors
                                    .black)),
                            enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(300),
                                borderSide: const BorderSide(color: Colors
                                    .black12)),
                            hintText: "Введите имейл",
                            labelText: "Введите имейл",
                            prefixIcon: const Icon(Icons.email),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30))),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(padding: const EdgeInsets.all(8.0),
                      child: TextFormField(
                        obscureText: togglevisibilty,
                        keyboardType: TextInputType.visiblePassword,
                        validator: (password) =>
                        password != null && password.length < 5
                            ? 'Введите пароль от 5 символов'
                            : null,
                        controller: passwordcontroller,
                        decoration: InputDecoration(
                          focusColor: Colors.black,
                          labelText: "Введите пароль",
                          hintText: "Введите пароль",
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                togglevisibilty = !togglevisibilty;
                              });
                            },
                            icon: togglevisibilty
                                ? const Icon(Icons.visibility_off)
                                : const Icon(Icons.visibility),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    buildbutton(),
                  ]),
            ),
          ),

    );
  }

  buildbutton() {
    return GestureDetector(
      onTap: () {
        if (formkey.currentState!.validate()) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Авторизация'),
            ),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          alignment: Alignment.center,
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Text(
            "Войти",
            style: TextStyle(color: Colors.white, fontSize: 30),
          ),
        ),
      ),
    );
  }
}
