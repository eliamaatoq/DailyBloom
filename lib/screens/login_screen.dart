import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import 'change_password_screen.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
final _formKey =
GlobalKey<FormState>();

final usernameController =
TextEditingController();

final passwordController =
TextEditingController();

bool hidePassword = true;

@override
void dispose() {
usernameController.dispose();
passwordController.dispose();
super.dispose();
}

bool hasThreeLetters(
String text,
) {
return RegExp(r'[A-Za-z]')
.allMatches(text)
.length >=
3;
}

Future<void> login() async {
if (!_formKey.currentState!
.validate()) {
return;
}

final savedUsername =
await StorageService.getUsername();

final savedPassword =
await StorageService.getPassword();

if (savedUsername.isEmpty ||
savedPassword.isEmpty) {
if (!mounted) return;

ScaffoldMessenger.of(context)
.showSnackBar(
const SnackBar(
content: Text(
"No account found. Please create one first.",
),
),
);

return;
}

if (usernameController.text
.trim() !=
savedUsername ||
passwordController.text !=
savedPassword) {
if (!mounted) return;

ScaffoldMessenger.of(context)
.showSnackBar(
const SnackBar(
content: Text(
"Incorrect username or password.",
),
),
);

return;
}

await StorageService.saveLogin(
true,
);

if (!mounted) return;

Navigator.pushReplacement(
context,
MaterialPageRoute(
builder: (_) =>
const HomeScreen(),
),
);
}

@override
Widget build(BuildContext context) {
return Scaffold(
body: SafeArea(
child:
SingleChildScrollView(
padding:
const EdgeInsets.all(
24,
),
child: Form(
key: _formKey,
child: Column(
children: [
const SizedBox(
height: 20,
),

Container(
width: 110,
height: 110,
decoration:
BoxDecoration(
color:
Colors.green
.shade100,
shape:
BoxShape.circle,
),
child:
const Center(
child: Text(
"🌸",
style:
TextStyle(
fontSize:
60,
),
),
),
),

const SizedBox(
height: 25,
),

const Text(
"Welcome Back",
style: TextStyle(
fontSize: 32,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 10,
),

const Text(
"Login to continue growing your garden.",
textAlign:
TextAlign.center,
style: TextStyle(
fontSize: 16,
color:
Colors.grey,
),
),

const SizedBox(
height: 35,
),
TextFormField(
controller: usernameController,
decoration: const InputDecoration(
labelText: "Username",
hintText: "Enter your username",
prefixIcon: Icon(
Icons.person,
),
),
validator: (value) {
if (value == null ||
value.trim().isEmpty) {
return "Please enter your username";
}

if (value.trim().length < 4) {
return "Username must be at least 4 characters";
}

return null;
},
),

const SizedBox(
height: 22,
),

TextFormField(
controller: passwordController,
obscureText: hidePassword,
decoration: InputDecoration(
labelText: "Password",
hintText: "Enter your password",
prefixIcon: const Icon(
Icons.lock,
),
suffixIcon: IconButton(
icon: Icon(
hidePassword
? Icons.visibility
: Icons.visibility_off,
),
onPressed: () {
setState(() {
hidePassword =
!hidePassword;
});
},
),
),
validator: (value) {
if (value == null ||
value.isEmpty) {
return "Please enter your password";
}

if (value.length < 8) {
return "Password must be at least 8 characters";
}

if (!hasThreeLetters(value)) {
return "Password must contain at least 3 letters";
}

if (!RegExp(
r'[A-Z]',
).hasMatch(value)) {
return "Password must contain at least one capital letter";
}

if (!RegExp(
r'[0-9]',
).hasMatch(value)) {
return "Password must contain at least one number";
}

if (!RegExp(
r'[!@#\$%^&*(),.?":{}|<>]',
).hasMatch(value)) {
return "Password must contain at least one special character";
}

return null;
},
),

const SizedBox(
height: 10,
),

Align(
alignment:
Alignment.centerLeft,
child: Text(
"Password must contain:\n"
"• At least 8 characters\n"
"• At least 3 letters\n"
"• At least 1 capital letter\n"
"• At least 1 number\n"
"• At least 1 special character",
style: TextStyle(
fontSize: 12,
color:
Colors.grey.shade600,
),
),
),

const SizedBox(
height: 30,
),
  SizedBox(
    width: double.infinity,
    height: 58,
    child: FilledButton.icon(
      onPressed: login,
      icon: const Icon(
        Icons.login,
      ),
      label: const Text(
        "LOGIN",
        style: TextStyle(
          fontSize: 18,
          fontWeight:
          FontWeight.bold,
        ),
      ),
    ),
  ),

  const SizedBox(
    height: 20,
  ),

  TextButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const ChangePasswordScreen(),
        ),
      );
    },
    icon: const Icon(
      Icons.lock_reset,
    ),
    label: const Text(
      "Forgot Password?",
    ),
  ),

  const SizedBox(
    height: 8,
  ),

  Row(
    mainAxisAlignment:
    MainAxisAlignment.center,
    children: [
      const Text(
        "Don't have an account?",
      ),
      TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const RegisterScreen(),
            ),
          );
        },
        child: const Text(
          "Create Account",
          style: TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),
    ],
  ),

  const SizedBox(
    height: 15,
  ),
],
),
),
),
),
);
}
}