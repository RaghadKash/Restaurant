import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StatusOrderRealtimeTest extends StatefulWidget {
  const StatusOrderRealtimeTest({super.key});

  @override
  State<StatusOrderRealtimeTest> createState() => _StatusOrderRealtimeTestState();
}

class _StatusOrderRealtimeTestState extends State<StatusOrderRealtimeTest> {

  final CollectionReference ordersRef = FirebaseFirestore.instance.collection('order');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order Status'),
      ),
      body: Container(
        color: Colors.cyan,
        child: StreamBuilder<QuerySnapshot>(
          stream: ordersRef.snapshots(), // Listen to real-time updates
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator()); // Show loading indicator while waiting
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}')); // Show error if any
            }


            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(child: Text('No orders found'));
            }


            var orderDoc = snapshot.data!.docs.first;
            var orderStatus = orderDoc['status'];

            return Center(
              child: Text(
                'Order Status: $orderStatus',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
