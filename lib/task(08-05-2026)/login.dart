import 'package:flutter/material.dart';
import 'package:fluttertask/common.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();
  var _formkey = GlobalKey<FormState>();
  var passIsVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Form"),),
      body: Form(
        key: _formkey,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              TextFormField(
                controller:email,
                decoration:
                  InputDecoration(
                      hintText: "Enter You Email",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email_outlined)
                  ),
                validator:(value)
                {
                  if(value!.isEmpty) {
                      return "Please Enter Email";
                  }
                  },),
              SizedBox(height: 20),
          TextFormField(
            controller: pass,
            obscureText: passIsVisible,
            decoration: InputDecoration(
              hintText: "Enter Your Password",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.password_outlined),
              suffixIcon: IconButton(
                icon: Icon(
                  passIsVisible ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    passIsVisible = !passIsVisible;
                  });
                },
              ),
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "Please Enter Password";
              }
            },
          ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  String e = email.text.toString();
                  String p = pass.text.toString();

                  if(_formkey.currentState!.validate()){

                    if(e == "nandanpopat@gmail.com" && p == "123456"){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Login Success"))
                      );

                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context)=> CommonScreen()
                          )
                      );
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Login Failed"))
                      );
                    }
                  }
                },
                child: Text("Login"),
              ),
            ]
      ),
      ),
      ),
      );
  }
}
