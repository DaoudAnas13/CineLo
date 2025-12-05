import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingScreen extends StatefulWidget {
  final String movieTitle;
  const BookingScreen({super.key, required this.movieTitle});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final Set<String> selectedSeats = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movieTitle)),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            height: 10,
            margin: const EdgeInsets.symmetric(horizontal: 40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              boxShadow: [BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: 10, spreadRadius: 2)]
            ),
          ),
          const Text("SCREEN", style: TextStyle(color: Colors.grey)),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: 40,
              itemBuilder: (context, index) {
                final id = 'S$index';
                final isSelected = selectedSeats.contains(id);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      isSelected ? selectedSeats.remove(id) : selectedSeats.add(id);
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red : Colors.grey[800],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(child: Text(id, style: const TextStyle(fontSize: 10))),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.black12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total: \$${selectedSeats.length * 12}.00", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                FilledButton(
                  onPressed: selectedSeats.isEmpty ? null : () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Tickets Booked! 🎟️")));
                    context.pop();
                  },
                  child: const Text("Confirm"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}