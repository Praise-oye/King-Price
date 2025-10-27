import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kingprice/auth/bloc/authentication_bloc.dart';
import 'package:kingprice/auth/register.dart';
import 'package:kingprice/home/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthenticationBloc authenticationBloc = AuthenticationBloc();
  bool _obscureText = true;
  bool isLoading = true;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
      bloc: authenticationBloc,
      listener: (context, state) {
        if (state is LoginLoadedState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Column(children: [Text(state.successMessage)])),
          );
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (context) => Home()));
        }
        if (state is LoginFailedState){
           ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Column(children: [Text(state.errorMessage)])),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: SvgPicture.asset(
                    "images/kingpricelogo.svg",
                    height: screenHeight * 0.16,
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                TextField(
                  obscureText: _obscureText,
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: "Enter your password",

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                SizedBox(
                  width: screenWidth,
                  child: state is LoginLoadingState
                      ? Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          onPressed: () {
                            if (emailController.text.isEmpty ||
                                passwordController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Column(
                                    children: [Text("Please fill all fields")],
                                  ),
                                ),
                              );
                              return;
                            }
                            authenticationBloc.add(
                              LoginButtonClickedEvent(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                            );
                          },
                          child: Text("Login"),
                        ),
                ),
                SizedBox(height: screenHeight * 0.02),
                GestureDetector(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => Register()));
                  },
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [Text("Don't have an account? Register")],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
