import 'package:flutter/material.dart';
import 'package:tourism_app/features/homepage/presentation/widgets/circuit_list_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text('Tour Tanzania', style: TextStyle(color: Color(0xFFFBE790))),
        ),
        backgroundColor: Colors.green,
      ),

      body: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: screenWidth,
                height: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/tourism-pic.jpg'),
                  fit: BoxFit.cover,
                  ),

                ),
              ),

              // floating Karibu Tanzania banner
              Positioned(
                bottom: 0,
                left: 35,
                child: Container(
                  width: 350,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(44),
                      bottomRight: Radius.circular(44)

                    ),
                  ),
                  child: Center(
                    child: Text(
                      'Karibu Tanzania',
                      style: TextStyle(
                        color: Color(0xFFFBE790),
                        fontSize: 26,
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 8,),

          // list of Tanzania tourism circuits
          const Expanded(child: CircuitListScreen())
        ],
      ),
    );
  }
}
