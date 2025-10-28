

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/pagina2.dart';
import 'package:flutter_application_1/widget/pagina3.dart';

class Pagina1 extends StatefulWidget{
  const Pagina1({super.key});
  @override
  State<StatefulWidget> createState(){
    return Disenio();
  } 
}

class Disenio extends State<Pagina1>{

  final TextEditingController numero1 = TextEditingController();
  final TextEditingController numero2 = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? validarNumero(String? value){
    if(value == null || value.isEmpty){
      return "El campo no puede estar vacío";
    }
    final exp = RegExp(r"^[0-9]+$");
    if(!exp.hasMatch(value)){
      return "Solo se permiten números";
    }
    return null;
  }

  void validarDatos(){
    int num1 = int.tryParse(numero1.text) ?? 0;
    int num2 = int.tryParse(numero2.text) ?? 0;
    if(_formKey.currentState!.validate()){
      if(num1 != num2){
        if(num1 > num2){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Pagina2(numero1: num1,)));
        }else{
          Navigator.push(context, MaterialPageRoute(builder: (context) => Pagina3(numero2: num2,)));
        }
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Para continuar, primeor los numeros deben ser diferentes"),
        ));
      }

    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Los datos no son correctos"),
      ));
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inicio"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(

            children: [
              Expanded(
                flex: 4,
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      TextFormField(
                        controller: numero1,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Digite el primer numero",
                          border: OutlineInputBorder(), // para el borde del campo
                        ),
                        validator: validarNumero,
                      ),

                      SizedBox(height: 20,),

                      TextFormField(
                        controller: numero2,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Digite el segundo numero",
                          border: OutlineInputBorder(), // para el borde del campo
                        ),
                        validator: validarNumero,
                      ),
                    ],

                  ),
                ),
              ),

              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 70,                    
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: validarDatos,
                        child: const Text("Aceptar"),
                      ),
                    )
                  ],
                ),
              ),
            ],

          ),
        ),
      ),
    );
  }
}