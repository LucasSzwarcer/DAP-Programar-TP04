import 'package:dap_tp04_szwarcer_5lc/entites/product.dart';
import 'package:flutter/material.dart';


class ResultScreen extends StatelessWidget {

  final Product expensive;
  final Product cheap;
  final double average;

  const ResultScreen({
    super.key,
    required this.expensive,
    required this.cheap,
    required this.average,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Resultados'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Card(

              child: ListTile(

                title: const Text(
                  'Producto más caro',
                ),

                subtitle: Text(
                  '${expensive.name} - \$${expensive.price}',
                ),

              ),

            ),

            const SizedBox(height: 20),

            Card(

              child: ListTile(

                title: const Text(
                  'Producto más barato',
                ),

                subtitle: Text(
                  '${cheap.name} - \$${cheap.price}',
                ),

              ),

            ),

            const SizedBox(height: 20),

            Card(

              child: ListTile(

                title: const Text(
                  'Promedio',
                ),

                subtitle: Text(
                  '\$${average.toStringAsFixed(2)}',
                ),

              ),

            ),

          ],

        ),

      ),

    );

  }
}