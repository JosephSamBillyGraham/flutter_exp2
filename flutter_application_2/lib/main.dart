import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Travel Destination Explorer',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Travel Destinations',
            style: TextStyle(
              fontSize: 20,
              letterSpacing: 2,
            ),
          ),
          backgroundColor: Colors.blueGrey[800],
          foregroundColor: Colors.white,
        ),
        body: ListView(
          children: const [
            MyListItem(
              destinationName: 'Kyoto',
              imageurl: 'assets/images/kyoto.jpg',
              price: 1800,
            ),
            MyListItem(
              destinationName: 'Paris',
              imageurl: 'assets/images/peopleinparis.jpg',
              price: 2500,
            ),
            MyListItem(
              destinationName: 'New York',
              imageurl: 'assets/images/newyork.jpg',
              price: 3200,
            ),
            MyListItem(
              destinationName: 'Santorini',
              imageurl: 'assets/images/santorini.jpg',
              price: 2100,
            ),
            MyListItem(
              destinationName: 'Machu Picchu',
              imageurl: 'assets/images/machupicchu.jpg',
              price: 2800,
            ),
          ],
        ),
      ),
    );
  }
}

class MyListItem extends StatelessWidget {
  final String destinationName;
  final String imageurl;
  final double price;

  const MyListItem({
    super.key,
    required this.destinationName,
    required this.imageurl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    // Using a more international currency format for travel
    final priceFormat =
        NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 1,
      color: Colors.white,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[200],
            width: 150,
            height: 150,
            child: Image.asset(
              imageurl,
              width: 110,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                destinationName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Price: ${priceFormat.format(price)}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Booking a trip to $destinationName!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal[600],
                  foregroundColor: Colors.white,
                ),
                child: const Text('Book Now'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}