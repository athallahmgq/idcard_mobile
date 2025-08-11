import 'package:flutter/material.dart';
import 'package:idcard_mobile/screens/id_card.dart';

class Auth extends StatefulWidget {
  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {
  final TextEditingController _ngetik = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xff5B75FE)),
      body: Column(
        children: [
          Flexible(
            flex: 65,
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xff5B75FE),
                image: DecorationImage(
                  image: AssetImage('assets/images/auth_vector.png'),
                  alignment: Alignment(0, 0.6),
                  scale: 1,
                ),
              ),
            ),
          ),

          Flexible(
            flex: 35,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 50),
              decoration: BoxDecoration(color: Color(0xffFFFFFF)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'What is your firstname?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),

                  TextField(
                    controller: _ngetik,
                    decoration: InputDecoration(
                      hintText: 'Enter your first name',
                    ),
                  ),

                  SizedBox(height: 34),

                  ElevatedButton(
                    onPressed: () {
                      String name = _ngetik.text;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => IdCard(name: _ngetik.text),
                        ),
                        (route) => false,
                      );
                    },
                    child: Text(
                      "Get Your ID Card",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
