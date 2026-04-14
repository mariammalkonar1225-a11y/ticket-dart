import 'package:flutter/material.dart';

void main() {
  runApp(TicketApp());
}

class TicketApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TicketPage());
  }
}

class TicketPage extends StatefulWidget {
  @override
  _TicketPageState createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {
  final nameController = TextEditingController();
  final ticketController = TextEditingController();

  int totalTickets = 50;
  int price = 100;
  String result = "";

  void bookTicket() {
    String name = nameController.text;
    int? tickets = int.tryParse(ticketController.text);

    if (tickets == null || tickets <= 0) {
      setState(() => result = "❌ Invalid tickets");
      return;
    }

    if (tickets > totalTickets) {
      setState(() => result = "❌ Only $totalTickets available");
      return;
    }

    int total = tickets * price;
    totalTickets -= tickets;

    setState(() {
      result =
          """
🧾 RECEIPT
Name: $name
Tickets: $tickets
Total: ₹$total
Remaining: $totalTickets
✅ Booking Successful
""";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🎟️ Ticket Booking"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Enter Name"),
            ),
            TextField(
              controller: ticketController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Number of Tickets"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: bookTicket, child: Text("Book Now")),
            SizedBox(height: 20),
            Text(result),
          ],
        ),
      ),
    );
  }
}
