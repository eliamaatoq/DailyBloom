import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../main.dart';
import '../services/storage_service.dart';
import 'change_password_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {
String username = "Bloom User";

String bio =
"Growing every day 🌱";

int totalXP = 0;
int completedHabits = 0;
int streak = 0;

bool isDarkMode = false;

File? profileImage;

final ImagePicker picker =
ImagePicker();

@override
void initState() {
super.initState();
loadProfile();
}

Future<void> loadProfile() async {
username =
await StorageService.getUsername();

totalXP =
await StorageService.getXP();

isDarkMode =
await StorageService.isDarkMode();

final imagePath =
await StorageService
.getProfileImage();

if (imagePath.isNotEmpty) {
profileImage = File(imagePath);
}

if (!mounted) return;

setState(() {});
}

Future<void> pickImage(
ImageSource source,
) async {
final image =
await picker.pickImage(
source: source,
imageQuality: 80,
);

if (image == null) return;

profileImage =
File(image.path);

await StorageService
.saveProfileImage(
image.path,
);

if (!mounted) return;

setState(() {});
}

Future<void> changePicture() async {
showModalBottomSheet(
context: context,
builder: (_) {
return SafeArea(
child: Wrap(
children: [
ListTile(
leading:
const Icon(
Icons.photo,
),
title: const Text(
"Choose from Gallery",
),
onTap: () async {
Navigator.pop(
context,
);

await pickImage(
ImageSource.gallery,
);
},
),

ListTile(
leading:
const Icon(
Icons.camera_alt,
),
title: const Text(
"Take a Photo",
),
onTap: () async {
Navigator.pop(
context,
);

await pickImage(
ImageSource.camera,
);
},
),
],
),
);
},
);
}

Future<void> editProfile() async {
final controller =
TextEditingController(
text: username,
);

await showDialog(
context: context,
builder: (_) {
return AlertDialog(
title: const Text(
"Edit Profile",
),

content:
TextField(
controller:
controller,
decoration:
const InputDecoration(
labelText:
"Username",
prefixIcon:
Icon(
Icons.person,
),
),
),

actions: [
TextButton(
onPressed: () {
Navigator.pop(
context,
);
},
child:
const Text(
"Cancel",
),
),

FilledButton(
onPressed:
() async {
if (controller.text
.trim()
.length <
4) {
return;
}

username =
controller.text
.trim();

await StorageService
.saveUsername(
username,
);

if (!mounted) {
return;
}

setState(() {});

Navigator.pop(
context,
);
},
child:
const Text(
"Save",
),
),
],
);
},
);
}
String plantLevel() {
if (totalXP < 100) {
return "🌱 Seed";
}

if (totalXP < 300) {
return "🌿 Sprout";
}

if (totalXP < 600) {
return "🌳 Tree";
}

return "🌸 Bloom";
}

Widget statCard(
IconData icon,
String title,
String value,
) {
return Container(
padding: const EdgeInsets.all(16),

decoration: BoxDecoration(
color:
Theme.of(context)
.cardColor,
borderRadius:
BorderRadius.circular(
22,
),
boxShadow: [
BoxShadow(
color: Colors.black
.withOpacity(.08),
blurRadius: 10,
offset:
const Offset(0, 5),
),
],
),

child: Column(
mainAxisAlignment:
MainAxisAlignment.center,
children: [
Icon(
icon,
color: Colors.green,
size: 34,
),

const SizedBox(
height: 12,
),

Text(
value,
textAlign:
TextAlign.center,
style:
const TextStyle(
fontSize: 28,
fontWeight:
FontWeight.bold,
),
),

const SizedBox(
height: 6,
),

Text(
title,
textAlign:
TextAlign.center,
maxLines: 2,
overflow:
TextOverflow.ellipsis,
style:
const TextStyle(
fontSize: 14,
),
),
],
),
);
}

Future<void> logout() async {
final result =
await showDialog<bool>(
context: context,
builder: (_) {
return AlertDialog(
title:
const Text(
"Logout",
),
content:
const Text(
"Are you sure you want to logout?",
),
actions: [
TextButton(
onPressed: () {
Navigator.pop(
context,
false,
);
},
child:
const Text(
"Cancel",
),
),

FilledButton(
style:
FilledButton.styleFrom(
backgroundColor:
Colors.red,
),
onPressed: () {
Navigator.pop(
context,
true,
);
},
child:
const Text(
"Logout",
),
),
],
);
},
);

if (result != true) {
return;
}

await StorageService.logout();

if (!mounted) return;

Navigator.pushAndRemoveUntil(
context,
MaterialPageRoute(
builder: (_) =>
const LoginScreen(),
),
(route) => false,
);
}

Future<void> deleteAccount() async {
final result =
await showDialog<bool>(
context: context,
builder: (_) {
return AlertDialog(
title:
const Text(
"Delete Account",
),
content:
const Text(
"This action cannot be undone.\n\nDelete your account?",
),
actions: [
TextButton(
onPressed: () {
Navigator.pop(
context,
false,
);
},
child:
const Text(
"Cancel",
),
),

FilledButton(
style:
FilledButton.styleFrom(
backgroundColor:
Colors.red,
),
onPressed: () {
Navigator.pop(
context,
true,
);
},
child:
const Text(
"Delete",
),
),
],
);
},
);

if (result != true) {
return;
}

await StorageService
.deleteAccount();

if (!mounted) return;

Navigator.pushAndRemoveUntil(
context,
MaterialPageRoute(
builder: (_) =>
const LoginScreen(),
),
(route) => false,
);
}
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(
"Profile & Settings",
),
centerTitle: true,
),

body: ListView(
padding: const EdgeInsets.all(20),
children: [

const SizedBox(height: 10),

Center(
child: Stack(
alignment: Alignment.bottomRight,
children: [

CircleAvatar(
radius: 60,
backgroundColor:
Colors.green.shade200,
backgroundImage:
profileImage != null
? FileImage(
profileImage!,
)
: null,
child: profileImage == null
? const Icon(
Icons.person,
size: 60,
)
: null,
),

CircleAvatar(
radius: 20,
backgroundColor:
Colors.green,
child: IconButton(
icon: const Icon(
Icons.camera_alt,
color: Colors.white,
size: 18,
),
onPressed:
changePicture,
),
),

],
),
),

const SizedBox(
height: 20,
),

Center(
child: Text(
username,
style:
const TextStyle(
fontSize: 30,
fontWeight:
FontWeight.bold,
),
),
),

const SizedBox(
height: 8,
),

Center(
child: Text(
bio,
style: TextStyle(
fontSize: 15,
color: Colors.grey.shade600,
),
),
),

const SizedBox(
height: 25,
),

FilledButton.icon(
onPressed:
editProfile,
icon: const Icon(
Icons.edit,
),
label: const Text(
"Edit Profile",
),
),

const SizedBox(
height: 25,
),

Card(
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
20,
),
),
child: SwitchListTile(
value: isDarkMode,

secondary:
const Icon(
Icons.dark_mode,
),

title: const Text(
"Dark Mode",
),

subtitle: const Text(
"Use dark appearance",
),

onChanged:
(value) async {

await StorageService
.saveDarkMode(
value,
);

if (!mounted) {
return;
}

DailyBloomApp.of(
context,
).changeTheme(
value,
);

setState(() {
isDarkMode =
value;
});
},
),
),

const SizedBox(
height: 15,
),

Card(
shape:
RoundedRectangleBorder(
borderRadius:
BorderRadius.circular(
20,
),
),

child: ListTile(
leading:
const Icon(
Icons.lock_reset,
),

title:
const Text(
"Change Password",
),

subtitle:
const Text(
"Update your account password",
),

trailing:
const Icon(
Icons.chevron_right,
),

onTap: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const ChangePasswordScreen(),
),
);
},
),
),

const SizedBox(
height: 25,
),
  GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics:
    const NeverScrollableScrollPhysics(),

    crossAxisSpacing: 15,
    mainAxisSpacing: 15,

    // Gives the cards more height
    childAspectRatio: 0.90,

    children: [

      statCard(
        Icons.local_florist,
        "Plant XP",
        "$totalXP",
      ),

      statCard(
        Icons.park,
        "Plant Level",
        plantLevel(),
      ),

      statCard(
        Icons.local_fire_department,
        "Current Streak",
        "$streak Days",
      ),

      statCard(
        Icons.check_circle,
        "Completed Habits",
        "$completedHabits",
      ),

    ],
  ),

  const SizedBox(
    height: 30,
  ),

  FilledButton.icon(
    onPressed: logout,

    style:
    FilledButton.styleFrom(
      backgroundColor:
      Colors.red,
    ),

    icon: const Icon(
      Icons.logout,
    ),

    label: const Text(
      "Logout",
    ),
  ),

  const SizedBox(
    height: 15,
  ),

  OutlinedButton.icon(
    onPressed:
    deleteAccount,

    style:
    OutlinedButton.styleFrom(
      minimumSize:
      const Size(
        double.infinity,
        55,
      ),

      foregroundColor:
      Colors.red,
    ),

    icon: const Icon(
      Icons.delete_forever,
    ),

    label: const Text(
      "Delete Account",
    ),
  ),

  const SizedBox(
    height: 30,
  ),

],
),
);
}
}