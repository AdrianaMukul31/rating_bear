import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  StateMachineController? controller;
  SMIBool? isChecking;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;
  SMINumber? numLook;
  
  @override
  Widget build(BuildContext context) {
    //para obtener el tamaño de la pantalla (dispositivo)
    final Size size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                width: size.width,
                height: 200,
                child: RiveAnimation.asset(
                  'assets/animated_login_character.riv',
                  stateMachines: ["Login Machine"],
                  onInit: (artboard) {
                    controller = StateMachineController.fromArtboard(
                      artboard,
                      "Login Machine",
                    );

                    if (controller == null) return;
                    artboard.addController(controller!);
                    isChecking = controller!.findSMI<SMIBool>('isChecking');
                    trigSuccess = controller!.findSMI('trigSuccess');
                    trigFail = controller!.findSMI('trigFail');

                    //2.3 enlazar variable con la animacion
                    numLook = controller!.findSMI('numLook');
                  },
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: size.width,
                child: const Text(
                  " Enjoying Sounter?",
                  textAlign: TextAlign.center, //alinear texto a la derecha
                  style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: size.width,
                child: const Text(
                  " With how many stars do",
                  textAlign: TextAlign.center, //alinear texto a la derecha
                  style: TextStyle(
                    color: Colors.grey,
                  fontSize: 28,
                  ),
                ),
              ),
              SizedBox(
                width: size.width,
                child: const Text(
                  "you rate your experience.",
                  textAlign: TextAlign.center, //alinear texto a la derecha
                  style: TextStyle(
                    color: Colors.grey,
                  fontSize: 28,
                  ),
                ),
              ),
              SizedBox(
                width: size.width,
                child: const Text(
                  " Tap a star to rate!",
                  textAlign: TextAlign.center, //alinear texto a la derecha
                  style: TextStyle(
                    color: Colors.grey,
                  fontSize: 28,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              RatingBar.builder(
                initialRating: 0, //calificacion inicial
                minRating: 1, //calificacion minima
                direction: Axis.horizontal,
                itemCount: 5,
                itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Colors.yellow,
                ),
                onRatingUpdate: (rating) {
                  //print(rating);
                  if (rating >= 4) {
                    trigSuccess?.fire();
                  } else {
                    trigFail?.fire(); //si es menor a 4 estrellas, el fire sirve para activar la animacion de fallo
                  }
                },
              ),
              SizedBox(height: 10),
              // Botón estilo andriod, onPressed todos los botnones
              MaterialButton(
                minWidth: size.width,
                height: 50,
                color: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Rate now', style: TextStyle(color: Colors.white)),
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: size.width,
                child: const Text(
                  " NO THANKS",
                  textAlign: TextAlign.center, //alinear texto a la derecha
                  style: TextStyle(
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  ),
                ),
              ),
              

              
            ],
          ),
        ),
      ),

      
    );
          
}
}