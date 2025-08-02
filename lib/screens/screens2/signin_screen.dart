import 'package:flutter/material.dart';
import 'package:planzo_app/models/logindata.dart';
import 'package:planzo_app/screens/main_screen.dart';
import 'package:planzo_app/screens/screens2/signup_screen.dart';
class MyLoginPage extends StatefulWidget {
  const MyLoginPage({super.key});

  @override
  State<MyLoginPage> createState() => _MyLoginPageState();
}

class _MyLoginPageState extends State<MyLoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obsecuretext = true;

  void _validateAndLogin() {
    if (_formKey.currentState!.validate()) {
      final matchedUser = userlist.firstWhere(
        (user) =>
            user.usernames.toLowerCase() ==
                _usernameController.text.toLowerCase() &&
            user.userpassword == _passwordController.text,
        orElse: () => Userdetails(
            usernames: '',
            useremail: '',
            userpassword: '',
            profileurl: '',
            phonenumber: '',
            aboutMe: ''),
      );
      if (matchedUser.usernames.isNotEmpty) {
        matched.clear();
        matched.add(matchedUser);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => MyMainScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [ Color(0xFF573179),Colors.black,],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Welcome Back!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Sign in to continue",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 48),
                  TextFormField(
                    controller: _usernameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person_outline, color: Colors.white),
                      hintText: "Username",
                      hintStyle: const TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a username';
                      }
                      bool userExists = userlist.any(
                        (user) =>
                            user.usernames.toLowerCase() == value.toLowerCase(),
                      );
                      if (!userExists) {
                        return 'Username not found';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obsecuretext,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline, color: Colors.white),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obsecuretext = !_obsecuretext;
                          });
                        },
                        icon: Icon(
                          _obsecuretext
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.white,
                        ),
                      ),
                      hintText: "Password",
                      hintStyle: const TextStyle(color: Colors.white),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.1),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a password';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }

                      bool validCredentials = userlist.any(
                        (user) =>
                            user.usernames.toLowerCase() ==
                                _usernameController.text.toLowerCase() &&
                            user.userpassword == value,
                      );
                      if (!validCredentials) {
                        return 'Incorrect password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyResetPassword(),
                          ),
                        );
                      },
                      child: const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _validateAndLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF573179),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 80, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(color: Colors.white),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



class MyResetPassword extends StatefulWidget {
  const MyResetPassword({super.key});

  @override
  State<MyResetPassword> createState() => _MyResetPasswordState();
}

class _MyResetPasswordState extends State<MyResetPassword> {
  final _formKey = GlobalKey<FormState>();
  bool _visibilitypassword = true;
  bool _visibilityconpassword = true;
  final TextEditingController _resetpasswordcontrol = TextEditingController();
  final TextEditingController _resetconpasswordcontrol = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF573179),Colors.black,],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Reset Password",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 48),
                    TextFormField(
                        obscureText: _visibilitypassword,
                        controller: _resetpasswordcontrol,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                            prefixIcon:
                                const Icon(Icons.lock_outline, color: Colors.white),
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _visibilitypassword = !_visibilitypassword;
                                  });
                                },
                                icon: Icon(
                                  _visibilitypassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.white,
                                )),
                            hintText: "Enter New Password",
                            hintStyle: const TextStyle(color: Colors.white),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.1),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            )),
                        validator: (value) {
                          if (value == null) {
                            return 'Please enter password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        }),
                    const SizedBox(height: 24),
                    TextFormField(
                        controller: _resetconpasswordcontrol,
                        obscureText: _visibilityconpassword,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                            prefixIcon:
                                const Icon(Icons.lock_outline, color: Colors.white),
                            suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _visibilityconpassword =
                                        !_visibilityconpassword;
                                  });
                                },
                                icon: Icon(
                                  _visibilityconpassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Colors.white,
                                )),
                            hintText: "Retype New Password",
                            hintStyle: const TextStyle(color: Colors.white),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.1),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            )),
                        validator: (value) {
                          if (value != _resetpasswordcontrol.text) {
                            return 'Password do not match';
                          }
                          return null;
                        }),
                    const SizedBox(height: 48),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Password Reset Successfully"),
                              backgroundColor: Color(0xFF573179),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Password Reset UnSuccessful"),
                              backgroundColor: Color(0xFF573179),
                              duration: Duration(seconds: 3),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF573179),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 80, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Update Password",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
