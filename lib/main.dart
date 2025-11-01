import 'package:flutter/material.dart';

void main() {
  runApp(
    MyApp()
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Desabilitar o debug
      debugShowCheckedModeBanner: false,
      home: HomePage()
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int contador = 0;

  void decremento(){
    setState(() {
    contador--;  
    });
    print(contador);
  }

  void incremento(){
    setState(() {
    contador++;
    });
    print (contador);
  }

  bool get isEmpty => contador == 0;
  bool get isFull => contador == 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/socrates.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(
            isFull ? 'Ingresso Esgotado!!' : 'Ingresso ainda disponível',
                style: TextStyle(
                  fontSize: 26,
                  color: isFull ? Colors.red : Colors.white,
                    fontWeight: FontWeight.w700,
                      shadows: [
                        Shadow(
                          offset: Offset(5, 5), // deslocamento da sombra (x, y)
                            blurRadius: 2.0, // quanto mais alto, mais suave a sombra
                          color: Colors.black.withOpacity(0.8), // cor da sombra
      ),
    ],
  ),
),

          Padding(padding: EdgeInsets.all (40),
          child: Text(
            contador.toString(),
          style: TextStyle(
            fontSize: 80, 
            color: isFull ? Colors.red: Color.fromARGB(255, 4, 87, 154),
            fontWeight: FontWeight.w700,
            shadows: [
                        Shadow(
                          offset: Offset(5, 5), // deslocamento da sombra (x, y)
                            blurRadius: 2.0, // quanto mais alto, mais suave a sombra
                          color: Colors.black.withOpacity(0.8), // cor da sombra
          ),
            ],
          ),
          ),
          ),
        
          Row(
            mainAxisAlignment: MainAxisAlignment.center, children: [
              TextButton(onPressed: isFull ? null: incremento,
              style: TextButton.styleFrom(
                backgroundColor: isFull ? Colors.blue.withOpacity(0.5): Colors.blue,
                fixedSize: const Size(100, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              
              
              child: Text ('Comprar',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              ),
              ),

              SizedBox(width: 32,),
              TextButton(onPressed: isEmpty ? null: decremento,
              style: TextButton.styleFrom(
                backgroundColor: isEmpty ? Colors.blue.withOpacity(0.5): Colors.blue,
                fixedSize: const Size(100, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              
              child: Text ('Voltar',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
}
}
