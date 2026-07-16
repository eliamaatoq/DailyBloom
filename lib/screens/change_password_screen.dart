import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({
    super.key,
  });

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {
final _formKey =
GlobalKey<FormState>();

final usernameController =
TextEditingController();

final oldPasswordController =
TextEditingController();

final newPasswordController =
TextEditingController();

final confirmPasswordController =
TextEditingController();

bool hideOldPassword = true;
bool hideNewPassword = true;
bool hideConfirmPassword = true;

@override
void dispose() {
usernameController.dispose();
oldPasswordController.dispose();
newPasswordController.dispose();
confirmPasswordController.dispose();
super.dispose();
}

bool hasThreeLetters(
String text,
) {
return RegExp(
r'[A-Za-z]',
).allMatches(text).length >= 3;
}

Future<void> changePassword() async {
if (!_formKey.currentState!
.validate()) {
return;
}

final success =
await StorageService.changePassword(
username:
usernameController.text.trim(),
oldPassword:
oldPasswordController.text,
newPassword:
newPasswordController.text,
);

if (!mounted) return;

if (!success) {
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

ScaffoldMessenger.of(context)
.showSnackBar(
const SnackBar(
content: Text(
"Password changed successfully!",
),
),
);

Navigator.pop(context);
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(
"Change Password",
),
),
body: SafeArea(
child: SingleChildScrollView(
padding:
const EdgeInsets.all(24),
child: Form(
key: _formKey,
child: Column(
children: [
const SizedBox(
height: 10,
),

Container(
height: 100,
width: 100,
decoration:
BoxDecoration(
color:
Colors.green.shade100,
shape:
BoxShape.circle,
),
child:
const Center(
child: Icon(
Icons.lock_reset,
size: 55,
color:
Colors.green,
),
),
),

const SizedBox(
height: 25,
),

const Text(
"Change Password",
style: TextStyle(
fontSize: 30,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 10,
),

const Text(
"Verify your account before creating a new password.",
textAlign:
TextAlign.center,
),

const SizedBox(
height: 35,
),
TextFormField(
controller: usernameController,
decoration: const InputDecoration(
labelText: "Username",
prefixIcon: Icon(
Icons.person,
),
),
validator: (value) {
if (value == null ||
value.trim().isEmpty) {
return "Enter your username";
}

if (value.trim().length < 4) {
return "Username must be at least 4 characters";
}

return null;
},
),

const SizedBox(height: 20),

TextFormField(
controller: oldPasswordController,
obscureText: hideOldPassword,
decoration: InputDecoration(
labelText: "Current Password",
prefixIcon: const Icon(
Icons.lock,
),
suffixIcon: IconButton(
icon: Icon(
hideOldPassword
? Icons.visibility
: Icons.visibility_off,
),
onPressed: () {
setState(() {
hideOldPassword =
!hideOldPassword;
});
},
),
),
validator: (value) {
if (value == null ||
value.isEmpty) {
return "Enter your current password";
}

return null;
},
),

const SizedBox(height: 20),

TextFormField(
controller: newPasswordController,
obscureText: hideNewPassword,
decoration: InputDecoration(
labelText: "New Password",
prefixIcon: const Icon(
Icons.lock_reset,
),
suffixIcon: IconButton(
icon: Icon(
hideNewPassword
? Icons.visibility
: Icons.visibility_off,
),
onPressed: () {
setState(() {
hideNewPassword =
!hideNewPassword;
});
},
),
),
validator: (value) {
if (value == null ||
value.isEmpty) {
return "Enter a new password";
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

const SizedBox(height: 10),

Align(
alignment: Alignment.centerLeft,
child: Text(
"New password must contain:\n"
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

const SizedBox(height: 20),
  TextFormField(
    controller:
    confirmPasswordController,
    obscureText:
    hideConfirmPassword,
    decoration: InputDecoration(
      labelText:
      "Confirm New Password",
      prefixIcon: const Icon(
        Icons.lock_outline,
      ),
      suffixIcon: IconButton(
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
        return "Confirm your new password";
      }

      if (value !=
          newPasswordController.text) {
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
      onPressed: changePassword,
      icon: const Icon(
        Icons.lock_reset,
      ),
      label: const Text(
        "CHANGE PASSWORD",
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

  OutlinedButton.icon(
    onPressed: () {
      Navigator.pop(context);
    },
    icon: const Icon(
      Icons.arrow_back,
    ),
    label: const Text(
      "Back",
    ),
    style: OutlinedButton.styleFrom(
      minimumSize: const Size(
        double.infinity,
        55,
      ),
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