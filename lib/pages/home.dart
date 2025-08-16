// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:your_wardrobe/model/item.dart';
import 'package:your_wardrobe/pages/checkOut.dart';
import 'package:your_wardrobe/pages/details_screen.dart';
import 'package:your_wardrobe/pages/profile_page.dart';
import 'package:your_wardrobe/provider/cart.dart';
import 'package:your_wardrobe/shared/appbar.dart';
import 'package:your_wardrobe/shared/colores.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _searchController = TextEditingController();
  List<Item> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = items;
    _searchController.addListener(_filterItems);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredItems = items.where((item) {
        return item.name.toLowerCase().contains(query) ||
            item.price.toString().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<Cart>(context);
    final user = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Your Wardrobe', style: TextStyle(color: Colors.white)),
        backgroundColor: pinkCol,
        actions: [ProductsAndPrice()],
      ),
      drawer: _buildDrawer(context, user),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              ),
            ),
          ),
          Expanded(
            child: _buildProductGrid(context, cart, filteredItems),
          ),
        ],
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context, Cart cart, List<Item> itemsToDisplay) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: itemsToDisplay.length,
        itemBuilder: (context, index) {
          return _productCard(context, cart, itemsToDisplay[index]);
        },
      ),
    );
  }


  Widget _buildDrawer(BuildContext context, User user) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [pinkCol, Colors.pinkAccent],
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(user.photoURL ?? ''),
            ),
            accountName: Text(user.displayName ?? 'User'),
            accountEmail: Text(user.email ?? ''),
          ),
          Expanded(
            child: ListView(
              children: [
                _drawerItem(Icons.home, 'Home', () => Navigator.pop(context)),
                _drawerItem(Icons.shopping_bag, 'My Cart', () {
                  Navigator.push(context, 
                    MaterialPageRoute(builder: (context) => Checkout()));
                }),
                _drawerItem(Icons.person, 'Profile', () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (context) => ProfilePage()));
                }),
                _drawerItem(Icons.info, 'About', () {}),
                Divider(),
                _drawerItem(Icons.logout, 'Logout', () {
                  FirebaseAuth.instance.signOut();
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Developed by Hanan Alashqar © 2025',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: pinkCol),
      title: Text(title),
      onTap: onTap,
    );
  }

  

  Widget _productCard(BuildContext context, Cart cart, Item item) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(context,
            MaterialPageRoute(builder: (context) => Details(product: item)));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  item.imgPath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${item.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: pinkCol,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.add_circle, color: pinkCol),
                        onPressed: () => cart.add(item),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}