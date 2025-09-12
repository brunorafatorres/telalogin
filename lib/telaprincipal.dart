import 'package:flutter/material.dart';

class Telaprincipal extends StatefulWidget {
  const Telaprincipal({super.key});

  @override
  State<Telaprincipal> createState() => _TelaprincipalState();
}

class _TelaprincipalState extends State<Telaprincipal> {
  var _hideText = false;
  var _controller1 = TextEditingController();
  var _controller2 = TextEditingController();
  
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
                controller: _controller1,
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
                controller: _controller2,
                obscureText: _hideText,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  labelText: "Senha",
                  hint: Text("Digite sua senha"),
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: IconButton(
                    onPressed: () {
                    setState(() {  
                    _hideText = !_hideText;
                      });
                    },
                    icon: _hideText
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off),
                  ),
                ),
              ),

              SizedBox(
                height: 15,
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    print(_controller1.text);
                    print(_controller2.text);
                  }, 
                  child: Text("Enviar"),
                )
              )
            ],
          ),
        ) 
      );
  }
}