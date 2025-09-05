import 'package:flutter/material.dart';

class Telaprincipal extends StatefulWidget {
  const Telaprincipal({super.key});

  @override
  State<Telaprincipal> createState() => _TelaprincipalState();
}

class _TelaprincipalState extends State<Telaprincipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Tela Login"),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        
        body: Container(
          width: double.infinity,
          margin: EdgeInsets.all(30),
          child: Column(
            children: [
              Image.asset("../assets/imagemIF.png",
              width: 200, 
              height: 200,
              ),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ), 
                  labelText: "Nome",
                  hint: Text("Digite seu nome"),
                  prefixIcon: Icon(Icons.person)
                ),
              ),

              SizedBox(
                height: 11,
                ),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  labelText: "Senha",
                  hint: Text("Digite sua senha"),
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: IconButton(
                    onPressed: null, 
                    icon: Icon(Icons.visibility)
                    ),
                ),
              ),
            ],
          ),
        ) 
      );
  }
}