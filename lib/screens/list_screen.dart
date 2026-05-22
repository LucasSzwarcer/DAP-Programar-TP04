import 'package:dap_tp04_szwarcer_5lc/entites/product.dart';
import 'package:dap_tp04_szwarcer_5lc/screens/result_screen.dart';
import 'package:flutter/material.dart';


class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() =>
      _ListScreenState();
}

class _ListScreenState
    extends State<ListScreen> {

  List<Product> products = [

    Product(
      name: 'Notebook',
      description: 'Notebook gamer',
      price: 1200,
    ),

    Product(
      name: 'Mouse',
      description: 'Mouse inalámbrico',
      price: 50,
    ),

  ];

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  final TextEditingController priceController =
      TextEditingController();

  void addProduct() {

    setState(() {

      products.add(

        Product(
          name: nameController.text,
          description:
              descriptionController.text,
          price: double.parse(
            priceController.text,
          ),
        ),

      );

      nameController.clear();
      descriptionController.clear();
      priceController.clear();

    });

  }

  void calculate() {

    Product expensive = products[0];
    Product cheap = products[0];

    for (var product in products) {

      if (product.price > expensive.price) {
        expensive = product;
      }

      if (product.price < cheap.price) {
        cheap = product;
      }

    }

    double average =
        (expensive.price + cheap.price) / 2;

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (context) => ResultScreen(

          expensive: expensive,
          cheap: cheap,
          average: average,

        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Productos'),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(

              controller: nameController,

              decoration: const InputDecoration(
                labelText: 'Nombre producto',
                border: OutlineInputBorder(),
              ),

            ),

            const SizedBox(height: 10),

            TextField(

              controller: descriptionController,

              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
              ),

            ),

            const SizedBox(height: 10),

            TextField(

              controller: priceController,

              decoration: const InputDecoration(
                labelText: 'Precio',
                border: OutlineInputBorder(),
              ),

            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addProduct,
              child: const Text(
                'Agregar producto',
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: calculate,
              child: const Text(
                'Calcular',
              ),
            ),

            const SizedBox(height: 20),

            Expanded(

              child: ListView.builder(

                itemCount: products.length,

                itemBuilder: (context, index) {

                  final product = products[index];

                  return Card(

                    child: ListTile(

                      title: Text(product.name),

                      subtitle: Text(
                        '${product.description} - \$${product.price}',
                      ),

                    ),

                  );

                },

              ),

            ),

          ],

        ),

      ),

    );

  }
}