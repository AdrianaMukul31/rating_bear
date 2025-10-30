import 'package:flutter/material.dart'; 
import 'package:rive/rive.dart'; 
import 'package:flutter_rating_bar/flutter_rating_bar.dart'; //  Widget para calificar con estrellas

//  Pantalla principal de calificación)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

//  Clase con estado para manejar animaciones y lógica
class _LoginScreenState extends State<LoginScreen> {
  //  Controlador de la animación Rive
  StateMachineController? controller;
  

  //  Variables que se conectan con la animación en Rive
  Artboard? _artboard; //se usa el _ para variables privadas
  SMIBool? isChecking;   // Indica si el oso está “revisando” o atento
  SMITrigger? trigSuccess; // Dispara animación de éxito
  SMITrigger? trigFail;    // Dispara animación de fallo
  SMINumber? numLook;      // Controla hacia dónde mira el oso (número = dirección de los ojos)

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size; //  Obtiene el tamaño de la pantalla
    double rating = 0;

    return Scaffold(
      backgroundColor: Colors.white, 
      body: SafeArea( // Evita que el contenido se meta debajo de la barra de estado
        child: SingleChildScrollView( //  Permite desplazarse si el contenido es largo
          physics: const BouncingScrollPhysics(), // Efecto de rebote al hacer scroll
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30), //  Márgenes
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos
              children: [
                //  Oso animado en Rive
                SizedBox(
                  width: size.width,
                  height: 200, // Tamaño del área de animación
                  child: RiveAnimation.asset(
                    'assets/animated_login_character.riv',
                    stateMachines: ["Login Machine"], // Usa la máquina de estados llamada “Login Machine”
                    onInit: (artboard) {
                      _artboard = artboard; // Guardamos el artboard para usarlo después
                      //  Cuando se carga la animación, inicializamos el controlador
                      controller = StateMachineController.fromArtboard(
                        artboard,
                        "Login Machine", // Nombre de la máquina en Rive
                      );

                      // Si no se pudo crear el controlador, salimos
                      if (controller == null) return;
                      //el artboard es el lienzo donde se dibuja la animación

                      // Agregamos el controlador al artboard (para que funcione)
                      artboard.addController(controller!);

                      //  Conectamos las variables del archivo Rive
                      isChecking = controller!.findSMI<SMIBool>('isChecking');
                      trigSuccess = controller!.findSMI<SMITrigger>('trigSuccess');
                      trigFail = controller!.findSMI<SMITrigger>('trigFail');
                      numLook = controller!.findSMI<SMINumber>('numLook');

                      //  Activamos al oso al iniciar
                      isChecking?.change(true);
                      numLook?.value = 50.0; // Mira al centro
                    },
                  ),
                ),
                const SizedBox(height: 20), // Espacio entre widgets

                
                const Text(
                  "Enjoying Sounter?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: 10),


                const Text(
                  "With how many stars do\nyou rate your experience?\nTap a star to rate!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 24,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 30),

                //  Barra de calificación con estrellas
                RatingBar.builder(
                  initialRating: rating, // Empieza sin estrellas seleccionadas
                  minRating: 0, // Calificación mínima
                  direction: Axis.horizontal, // Horizontal
                  itemCount: 5, // Número de estrellas
                  itemPadding: const EdgeInsets.symmetric(horizontal: 4.0), // Espacio entre estrellas
                  itemBuilder: (context, _) => const Icon( 
                    Icons.star,
                    color: Colors.yellow, 
                  ),
                  onRatingUpdate: (ratingnew) {
                    setState(() {
                      rating = ratingnew;
                    });
                    controller = StateMachineController.fromArtboard(
                        _artboard!,
                        "Login Machine", // Nombre de la máquina en Rive
                      ); 
                      if (_artboard == null) return; 
                      if (controller ==null){ 
                        _artboard!.removeController(controller!);//removemos el controlador anterior
                        controller!.dispose(); 
                      }
                    
                      _artboard!.addController(controller!);

                      //  Conectamos las variables del archivo Rive
                      isChecking = controller!.findSMI<SMIBool>('isChecking');
                      trigSuccess = controller!.findSMI<SMITrigger>('trigSuccess');
                      trigFail = controller!.findSMI<SMITrigger>('trigFail');
                      numLook = controller!.findSMI<SMINumber>('numLook');
                    //  Cada vez que el usuario cambia la calificación
                    isChecking?.change(true); // El oso se “activa”
                    numLook?.value = rating * 20; // Mueve la mirada del oso
                    //rating es un valor entre 0 y 5

                    //  Reacciona según la calificación
                    Future.delayed(const Duration(milliseconds: 1), () { 
                      if (rating >= 4) {
                        trigSuccess?.fire(); // Dispara animación de éxito
                      } else {
                        trigFail?.fire(); // Dispara animación de fallo
                      }
                    });
                  },
                ),

                const SizedBox(height: 30),

                // Botón principal
                MaterialButton(
                  minWidth: size.width * 0.8, 
                  height: 50, 
                  color: Colors.purple,
                  shape: RoundedRectangleBorder( 
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Rate now', 
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "NO THANKS",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
