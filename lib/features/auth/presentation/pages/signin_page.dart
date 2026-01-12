import 'package:blog_app/core/theme/color_pallate.dart';
import 'package:blog_app/features/auth/presentation/pages/singup_page.dart';
import 'package:blog_app/features/auth/presentation/widgets/authbutton.dart';
import 'package:blog_app/features/auth/presentation/widgets/authfield.dart';
import 'package:flutter/material.dart';

class SinginPage extends StatefulWidget {
  const SinginPage({super.key});

  @override
  State<SinginPage> createState() => _SinginPageState();
}

class _SinginPageState extends State<SinginPage> {
  
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Sign In",
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30,),
              Authfield(hintText: "Email", controller: _emailController,),
              SizedBox(height: 20),
              Authfield(hintText: "Password", controller:  _passwordController,  hideText: true,),
              SizedBox(height: 20),
              AuthButton(buttonText: "Sign in", onPressed: () {
                
              },),
              SizedBox(height: 20),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SingupPage()));
                },
                child: RichText(text: TextSpan(
                  text: "Don't have an account? ",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  children: [
                    TextSpan(
                      text: "Signup",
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
