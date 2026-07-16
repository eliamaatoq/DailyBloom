import 'package:flutter/material.dart';


class AddHabitScreen extends StatefulWidget {

  const AddHabitScreen({super.key});


  @override
  State<AddHabitScreen> createState()
  => _AddHabitScreenState();

}



class _AddHabitScreenState
    extends State<AddHabitScreen>{


  final controller =
  TextEditingController();



  @override
  Widget build(BuildContext context){


    return Scaffold(


      appBar:
      AppBar(
        title:
        const Text("New Challenge"),
      ),



      body:
      Padding(

        padding:
        const EdgeInsets.all(20),


        child:
        Column(

          children:[


            TextField(

              controller:
              controller,

              decoration:
              const InputDecoration(

                labelText:
                "Habit name",

                border:
                OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:20),



            FilledButton(

              onPressed:(){


                Navigator.pop(
                  context,
                  controller.text,
                );


              },


              child:
              const Text(
                "Create",
              ),

            )



          ],


        ),


      ),


    );


  }


}