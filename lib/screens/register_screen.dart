import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {
final _formKey =
GlobalKey<FormState>();

final usernameController =
TextEditingController();

final passwordController =
TextEditingController();

final confirmPasswordController =
TextEditingController();

bool hidePassword = true;
bool hideConfirmPassword = true;

@override
void dispose() {
usernameController.dispose();
passwordController.dispose();
confirmPasswordController.dispose();
super.dispose();
}

Future<void> createAccount() async {
if (!_formKey.currentState!
.validate()) {
return;
}

await StorageService.saveUsername(
usernameController.text.trim(),
);

await StorageService.savePassword(
passwordController.text,
);

if (!mounted) return;

ScaffoldMessenger.of(context)
.showSnackBar(
const SnackBar(
content: Text(
"🎉 Account created successfully!",
),
),
);

Navigator.pop(context);
}

bool hasThreeLetters(
String text,
) {
final letters =
RegExp(r'[A-Za-z]')
.allMatches(text)
.length;

return letters >= 3;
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
height: 15,
),

Container(
height: 110,
width: 110,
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
"Create Account",
style: TextStyle(
fontSize: 32,
fontWeight:
FontWeight
.bold,
),
),

const SizedBox(
height: 10,
),

const Text(
"Create your DailyBloom account",
textAlign:
TextAlign
.center,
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
controller:
usernameController,
decoration:
InputDecoration(
labelText:
"Username",
hintText:
"Minimum 4 characters",
prefixIcon:
const Icon(
Icons.person,
),
),
validator: (value) {
if (value == null ||
value
.trim()
.isEmpty) {
return "Enter a username";
}

if (value
.trim()
.length <
4) {
return "Username must be at least 4 characters";
}

return null;
},
),

const SizedBox(
height: 22,
),

TextFormField(
controller:
passwordController,
obscureText:
hidePassword,
decoration:
InputDecoration(
labelText:
"Password",
hintText:
"Create a strong password",
prefixIcon:
const Icon(
Icons.lock,
),
suffixIcon:
IconButton(
icon: Icon(
hidePassword
? Icons
.visibility
: Icons
.visibility_off,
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
value
.isEmpty) {
return "Enter a password";
}

if (value.length <
8) {
return "Password must be at least 8 characters";
}

if (!hasThreeLetters(
value)) {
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
height: 8,
),

Align(
alignment:
Alignment
.centerLeft,
child: Text(
"Password must contain:\n"
"• At least 8 characters\n"
"• At least 3 letters\n"
"• At least 1 capital letter\n"
"• At least 1 number\n"
"• At least 1 special character",
style: TextStyle(
color: Colors
.grey.shade600,
fontSize: 12,
),
),
),

const SizedBox(
height: 22,
),
  TextFormField(
    controller:
    confirmPasswordController,
    obscureText:
    hideConfirmPassword,
    decoration:
    InputDecoration(
      labelText:
      "Confirm Password",
      prefixIcon:
      const Icon(
        Icons.lock_outline,
      ),
      suffixIcon:
      IconButton(
        icon: Icon(
          hideConfirmPassword
              ? Icons.visibility
              : Icons.visibility_off,
        ),
        onPressed: () {
          setState(() {
            hideConfirmPassword =
            !hideConfirmPassword;
          });
        },
      ),
    ),
    validator: (value) {
      if (value == null ||
          value.isEmpty) {
        return "Confirm your password";
      }

      if (value !=
          passwordController.text) {
        return "Passwords do not match";
      }

      return null;
    },
  ),

  const SizedBox(
    height: 35,
  ),

  SizedBox(
    width: double.infinity,
    height: 58,
    child: FilledButton.icon(
      onPressed: createAccount,
      icon: const Icon(
        Icons.person_add,
      ),
      label: const Text(
        "CREATE ACCOUNT",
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

  TextButton(
    onPressed: () {
      Navigator.pop(context);
    },
    child: const Text(
      "Already have an account? Login",
    ),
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