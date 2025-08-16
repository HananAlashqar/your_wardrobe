// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:your_wardrobe/model/item.dart';
import 'package:your_wardrobe/shared/appbar.dart';
import 'package:your_wardrobe/shared/colores.dart';

class Details extends StatefulWidget {
  Item product;
  Details({required this.product});


  @override
  State<Details> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<Details> {
  bool isShowMore = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
         ProductsAndPrice()
        ],
        title: Text('Details screen', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.pink,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(widget.product.imgPath),
            SizedBox(height: 11),

            Text(
              '\$ ${widget.product.price}',
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  child: Text('New', style: TextStyle(fontSize: 15)),
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(width: 8),
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 26,
                      color: Color.fromARGB(255, 255, 191, 0),
                    ),
                    Icon(
                      Icons.star,
                      size: 26,
                      color: Color.fromARGB(255, 255, 191, 0),
                    ),
                    Icon(
                      Icons.star,
                      size: 26,
                      color: Color.fromARGB(255, 255, 191, 0),
                    ),
                    Icon(
                      Icons.star,
                      size: 26,
                      color: Color.fromARGB(255, 255, 191, 0),
                    ),
                    Icon(
                      Icons.star,
                      size: 26,
                      color: Color.fromARGB(255, 255, 191, 0),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.edit_location, size: 22, color: pinkCol),

                    SizedBox(width: 3),
                    Text(
                      widget.product.location,
                      style: TextStyle(fontSize: 15),
                      maxLines: isShowMore ? 3 : null,
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Details: ',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  backgroundColor: pinkCol,
                ),
                textAlign: TextAlign.start,
              ),
            ),

            SizedBox(height: 16),
            Center(
              child: Text(
                '   Elevate your athletic wardrobe with these   premium performance sneakers,   featured on LindaPriesen. Designed for both style and comfort, these shoes combine breathable mesh uppers with responsive cushioning for all-day wear. The sleek silhouette transitions effortlessly from workouts to casual outings, while the durable rubber outsole provides reliable traction. Available in multiple colorways to match your personal style',
              
                style: TextStyle(fontSize: 18),
                maxLines: isShowMore ? 3 : null,
                overflow: TextOverflow.fade,
              ),
            ),

            TextButton(
              onPressed: () {
                setState(() {
                  isShowMore = !isShowMore;
                });
              },

              child: Text(
                isShowMore ? 'show more' : 'show less',
                style: TextStyle(fontSize: 18, color: pinkCol),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
