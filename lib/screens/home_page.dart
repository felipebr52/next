import 'package:flutter/material.dart';
import 'package:next/screens/recibo.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        automaticallyImplyLeading: false, // Remove a seta de voltar padrão
        leading: Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: const CircleAvatar(
            backgroundColor: Color(0xFF1E1E1E),
            child: Icon(Icons.person, color: Color(0xFF00EB5E),),
          ),
        ),
        title: const Text(
          'Olá, Felipe',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bloco de Saldo
              InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ReciboPage()));//navega para a pag. de recibo/transaçoes
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [ 
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Saldo em conta',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.grey,
                          size: 14,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'R\$ 1.827,50',//saldo
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00EB5E),
                      ),
                    ),
                  ],
                ),
              ),
              ),
              const SizedBox(height: 30),

              // Menu Horizontal de Ícones
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.pix, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Pix',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.barcode_reader, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Pagar',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.transform, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Transferir',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.credit_card, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Cartão',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.phone_android, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Recarga',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 55,
                            height: 55,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1E1E1E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.attach_money, color: Color(0xFF00EB5E), size: 26),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Investir',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Área de Extrato Recente
              const Text(
                'Todos os serviços',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              // Itens do Extrato
              GridView.count(
                shrinkWrap: true, 
                physics: const NeverScrollableScrollPhysics(), 
                crossAxisCount: 3, 
                childAspectRatio: 2.0, 
                children: [//icones de "todos os serviços"
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.pix, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Pix', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.barcode_reader, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Pagar', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.monetization_on_outlined, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Investir', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.pix, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Pix', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.barcode_reader, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Pagar', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.monetization_on_outlined, color: Color(0xFF00EB5E), size: 32),
                        SizedBox(height: 10),
                        Text('Investir', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ],
              ), 
            ],
          ),
        ),
      ),
    );
  }
}
