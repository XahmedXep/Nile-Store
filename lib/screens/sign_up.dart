import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'main_screen.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  bool obscurePassword = true;
  bool obscureConfirm = true;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

  bool isActive = false;
  bool isLoading = false;

  void checkFields() {

    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passController.text.isNotEmpty &&
        confirmController.text.isNotEmpty &&
        passController.text == confirmController.text) {

      setState(() {
        isActive = true;
      });

    } else {

      setState(() {
        isActive = false;
      });
    }
  }

  InputDecoration buildInputDecoration(
      String label,
      IconData icon,
      {Widget? suffix}
      ) {

    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      prefixIcon: Icon(icon, color: Colors.grey),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding:
      const EdgeInsets.symmetric(vertical: 18),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide:
        BorderSide(color: Colors.grey.shade300),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide:
        BorderSide(color: Colors.grey.shade300),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide:
        const BorderSide(
          color: Colors.purple,
          width: 1.5,
        ),
      ),
    );
  }

  Widget socialButton(String text, String asset) {

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 14),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        color: Colors.white,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(asset, height: 20),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(

          padding:
          const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(12),
                ),

                child: IconButton(
                  icon: const Icon(Icons.arrow_back),

                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Sign up to get started",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              Center(
                child: Container(
                  padding: const EdgeInsets.all(25),

                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,

                    gradient: LinearGradient(
                      colors: [
                        Colors.purple,
                        Colors.pink,
                      ],
                    ),
                  ),

                  child: const Icon(
                    Icons.shopping_bag,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// NAME
              TextField(
                controller: nameController,
                onChanged: (v) => checkFields(),

                decoration: buildInputDecoration(
                  "Full Name",
                  Icons.person,
                ),
              ),

              const SizedBox(height: 15),

              /// EMAIL
              TextField(
                controller: emailController,
                onChanged: (v) => checkFields(),

                decoration: buildInputDecoration(
                  "Email",
                  Icons.email,
                ),
              ),

              const SizedBox(height: 15),

              /// PASSWORD
              TextField(
                controller: passController,
                obscureText: obscurePassword,
                onChanged: (v) => checkFields(),

                decoration: buildInputDecoration(
                  "Password",
                  Icons.lock,

                  suffix: IconButton(
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {

                      setState(() {
                        obscurePassword =
                        !obscurePassword;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// CONFIRM PASSWORD
              TextField(
                controller: confirmController,
                obscureText: obscureConfirm,
                onChanged: (v) => checkFields(),

                decoration: buildInputDecoration(
                  "Confirm Password",
                  Icons.lock,

                  suffix: IconButton(
                    icon: Icon(
                      obscureConfirm
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {

                      setState(() {
                        obscureConfirm =
                        !obscureConfirm;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// SIGN UP BUTTON
              GestureDetector(

                onTap: isActive
                    ? () async {

                  if (passController.text.length < 6) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(
                        backgroundColor: Colors.red,

                        content: Text(
                          "Password must be at least 6 characters",
                        ),
                      ),
                    );

                    return;
                  }

                  try {

                    setState(() {
                      isLoading = true;
                    });

                    UserCredential userCredential =
    await FirebaseAuth.instance
        .createUserWithEmailAndPassword(

  email: emailController.text.trim(),

  password: passController.text.trim(),
);

await userCredential.user!.updateDisplayName(
  nameController.text.trim(),
);

                    setState(() {
                      isLoading = false;
                    });

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(
                        backgroundColor: Colors.green,

                        content: Text(
                          "Account created successfully",
                        ),
                      ),
                    );

                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                        const MainScreen(),
                      ),
                    );

                  } on FirebaseAuthException catch (e) {

                    setState(() {
                      isLoading = false;
                    });

                    String message =
                        "Sign up failed";

                    if (e.code ==
                        'email-already-in-use') {

                      message =
                      "Email already in use";

                    } else if (e.code ==
                        'invalid-email') {

                      message =
                      "Invalid email";

                    } else if (e.code ==
                        'weak-password') {

                      message =
                      "Weak password";
                    }

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      SnackBar(
                        backgroundColor: Colors.red,
                        content: Text(message),
                      ),
                    );
                  }
                }
                    : null,

                child: Container(
                  width: double.infinity,

                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 16,
                  ),

                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(15),

                    color: isActive
                        ? Colors.purple
                        : Colors.grey.shade300,
                  ),

                  child: Center(

                    child: isLoading
                        ? const CircularProgressIndicator(
                      color: Colors.white,
                    )
                        : Text(
                      "Sign Up",

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                        FontWeight.bold,

                        color: isActive
                            ? Colors.white
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: const [

                  Expanded(
                    child: Divider(),
                  ),

                  Padding(
                    padding:
                    EdgeInsets.symmetric(
                      horizontal: 10,
                    ),

                    child: Text("OR"),
                  ),

                  Expanded(
                    child: Divider(),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              socialButton(
                "Continue with Google",
                "assets/google.png",
              ),

              socialButton(
                "Continue with Facebook",
                "assets/facebook.png",
              ),

              const SizedBox(height: 15),

              Center(
                child: RichText(

                  text: TextSpan(
                    text:
                    "Already have an account? ",

                    style:
                    const TextStyle(
                      color: Colors.grey,
                    ),

                    children: [

                      TextSpan(
                        text: "Log In",

                        style:
                        const TextStyle(
                          color: Colors.purple,
                          fontWeight:
                          FontWeight.bold,
                        ),

                        recognizer:
                        TapGestureRecognizer()

                          ..onTap = () {
                            Navigator.pop(context);
                          },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}