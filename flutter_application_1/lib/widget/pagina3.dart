
import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget{
  final int numero2;
  const Pagina3({super.key, required this.numero2});
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}

class Disenio extends State<Pagina3>{



  @override
  late int numero;
  @override
  void initState(){
    super.initState();
    numero = widget.numero2;
  }

  void numeroCuadrado(){
    int resultado = numero * numero;
    showDialog(
      context: context, 
      builder: (context){
        return AlertDialog(
          title: const Text("El numero cuadrado es:"),
          content: Text("$resultado"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Regresar"),
            ),
          ],
        );
      }
    );
  }

  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pagina 3"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("El numero mayor es: $numero"),
              SizedBox(height: 20,),
              SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: numeroCuadrado,
                  child: const Text("Aceptar"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}