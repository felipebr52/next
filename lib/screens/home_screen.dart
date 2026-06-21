import 'package:flutter/material.dart';
import 'package:next/screens/home_page.dart';


class PagLogin extends StatelessWidget {
  const PagLogin({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00EB5E),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // Ícone do usuario 
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF1E1E1E),
                child: Icon(Icons.person, size: 60, color: Color(0xFF00EB5E)),
              ),
              const SizedBox(height: 40),
 
              // entrada do nome
              TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Nome ou CPF',
                  labelStyle: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color.fromARGB(255, 0, 0, 0)),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF00EB5E)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
 
              // prompt  da Senha
              TextField(
                obscureText: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Senha',
                  labelStyle: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  suffixIcon: const Icon(Icons.visibility_off, color: Color.fromARGB(255, 0, 0, 0)),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color.fromARGB(255, 0, 0, 0)),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF00EB5E)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
 
              // "Esqueceu sua senha?"
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Esqueceu sua senha?',
                    style: TextStyle(color: Color(0xFF00EB5E), fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 30),
 
              // Botão Entrar
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF121212),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const HomePage()));
                  },
                  child: const Text(
                    'ENTRAR',
                    style: TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
 
              const Spacer(),
 
              // botões inferiores(pix, token e ajuda)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,//pix
                children: [
                  Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1E1E),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.lock_outline, color: Color(0xFF00EB5E), size: 28),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Token',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                  Column(
                    children: [//pix
                      Container(
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1E1E),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.pix, color: Color(0xFF00EB5E), size: 28),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Pix',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                  Column(
                    children: [//ajuda
                      Container(
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1E1E),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.help_outline, color: Color(0xFF00EB5E), size: 28),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Ajuda',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
