
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:your_wardrobe/provider/cart.dart';
import 'package:your_wardrobe/shared/appbar.dart';
import 'package:your_wardrobe/shared/colores.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  @override
  Widget build(BuildContext context) {
    final Carttt = Provider.of<Cart>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('checkout Screen', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink,
        actions: [ProductsAndPrice()],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: SizedBox(
              height: 550,
              child: ListView.builder(
                itemCount: Carttt.selectedProduct.length,
                itemBuilder: (BuildContext context, int index) {
                  return Card(
                    child: ListTile(
                      title: Text('${Carttt.selectedProduct[index].name}'),
                      subtitle: Text(
                        '${Carttt.selectedProduct[index].price} - ${Carttt.selectedProduct[index].location}',
                      ),
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(
                          Carttt.selectedProduct[index].imgPath,
                        ),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          Carttt.delete(Carttt.selectedProduct[index]);
                        },
                        icon: Icon(Icons.remove),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: Text(
              'pay \$${Carttt.price}',
              style: TextStyle(fontSize: 19,
              color: Colors.white),
            ),

            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(pinkCol),
              padding: WidgetStateProperty.all(EdgeInsets.all(12)),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
