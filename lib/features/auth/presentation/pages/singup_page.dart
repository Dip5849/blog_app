import 'package:blog_app/core/theme/color_pallate.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:blog_app/features/auth/presentation/pages/signin_page.dart';
import 'package:blog_app/features/auth/presentation/widgets/authbutton.dart';
import 'package:blog_app/features/auth/presentation/widgets/authfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({super.key});

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  
  final formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Sign Up",
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30,),
              Authfield(hintText: "Name", controller: _nameController,),
              SizedBox(height: 20),
              Authfield(hintText: "Email", controller: _emailController,),
              SizedBox(height: 20),
              Authfield(hintText: "Password", controller:  _passwordController,  hideText: true,),
              SizedBox(height: 20),
              AuthButton(buttonText: "Sign Up", onPressed: () {
                if (formKey.currentState!.validate()) {
                  context.read<AuthBloc>().add(
                    AuthSignUp(
                      name: _nameController.text,
                      email: _emailController.text,
                      password: _passwordController.text
                    )
                  );
                }
              },),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  SinginPage()));
                },
                child: RichText(text: TextSpan(
                  text: "Already have an account? ",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  children: [
                    TextSpan(
                      text: "Login",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppPallete.gradient2,
                        decoration: TextDecoration.underline
                      )
                    )
                  ]
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
