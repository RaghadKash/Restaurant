// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class OrderStatusScreen extends StatelessWidget {
//   final List<Order> orders = [
//     Order(id: 1, status: OrderStatus.pending),
//     Order(id: 2, status: OrderStatus.processing),
//     Order(id: 3, status: OrderStatus.completed),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('حالة الطلبات'),
//       ),
//       body: ListView.builder(
//         itemCount: orders.length,
//         itemBuilder: (context, index) {
//           return OrderCard(order: orders[index]);
//         },
//       ),
//     );
//   }
// }
//
// class Order {
//   final int id;
//   OrderStatus status;
//
//   Order({required this.id, required this.status});
// }
//
// enum OrderStatus { pending, processing, completed }
//
// class OrderCard extends StatefulWidget {
//   final Order order;
//
//   OrderCard({required this.order});
//
//   @override
//   _OrderCardState createState() => _OrderCardState();
// }
//
// class _OrderCardState extends State<OrderCard> {
//   void _updateOrderStatus(OrderStatus status) {
//     setState(() {
//       widget.order.status = status;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.all(10),
//       child: Padding(
//         padding: EdgeInsets.all(10),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'رقم الطلب: ${widget.order.id}',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             Stepper(
//               currentStep: widget.order.status.index,
//               onStepTapped: (index) => _updateOrderStatus(OrderStatus.values[index]),
//               steps: [
//                 Step(
//                   title: Text('قيد الانتظار'),
//                   content: Container(),
//                   isActive: widget.order.status.index >= OrderStatus.pending.index,
//                   state: widget.order.status == OrderStatus.pending
//                       ? StepState.editing
//                       : StepState.complete,
//                 ),
//                 Step(
//                   title: Text('قيد التجهيز'),
//                   content: Container(),
//                   isActive: widget.order.status.index >= OrderStatus.processing.index,
//                   state: widget.order.status == OrderStatus.processing
//                       ? StepState.editing
//                       : StepState.complete,
//                 ),
//                 Step(
//                   title: Text('مجهزة'),
//                   content: Container(),
//                   isActive: widget.order.status.index >= OrderStatus.completed.index,
//                   state: widget.order.status == OrderStatus.completed
//                       ? StepState.complete
//                       : StepState.indexed,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrderStatusScreen extends StatefulWidget {
  @override
  _OrderStatusScreenState createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  OrderStatus currentStatus = OrderStatus.pending;

  void _updateOrderStatus(OrderStatus status) {
    setState(() {
      currentStatus = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('حالة الطلب'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'رقم الطلب: 12345',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Stepper(
              currentStep: currentStatus.index,
              onStepTapped: (index) {
               // يمكنك إزالة هذا التعليق إذا كنت ترغب في تمكين المستخدم من النقر على الخطوات لتحديث الحالة
                _updateOrderStatus(OrderStatus.values[index]);
              },
              steps: [
                Step(
                  title: Text('قيد الانتظار'),
                  content: Container(),
                  isActive: currentStatus.index >= OrderStatus.pending.index,
                  state: currentStatus == OrderStatus.pending
                      ? StepState.editing
                      : StepState.complete,
                ),
                Step(
                  title: Text('قيد التجهيز'),
                  content: Container(),
                  isActive: currentStatus.index >= OrderStatus.processing.index,
                  state: currentStatus == OrderStatus.processing
                      ? StepState.editing
                      : StepState.complete,
                ),
                Step(
                  title: Text('مجهزة'),
                  content: Container(),
                  isActive: currentStatus.index >= OrderStatus.completed.index,
                  state: currentStatus == OrderStatus.completed
                      ? StepState.complete
                      : StepState.indexed,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum OrderStatus { pending, processing, completed }

//import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:async';
// import 'dart:convert';
//
// class UserOrderScreen extends StatefulWidget {
//   final int orderId;
//
//   UserOrderScreen({required this.orderId});
//
//   @override
//   _UserOrderScreenState createState() => _UserOrderScreenState();
// }
//
// class _UserOrderScreenState extends State<UserOrderScreen> {
//   late Timer _timer;
//   String orderStatus = 'pending';
//
//   @override
//   void initState() {
//     super.initState();
//     _fetchOrderStatus();
//     _timer = Timer.periodic(Duration(seconds: 5), (timer) {
//       _fetchOrderStatus();
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }
//
//   void _fetchOrderStatus() async {
//     final response = await http.get(
//       Uri.parse('http://192.168.43.18:5000/order/${widget.orderId}'),
//     );
//
//     if (response.statusCode == 200) {
//       setState(() {
//         orderStatus = jsonDecode(response.body)['status'];
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('فشل في جلب الحالة')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('حالة الطلب'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               'رقم الطلب: ${widget.orderId}',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 20),
//             Text(
//               'الحالة الحالية: $orderStatus',
//               style: TextStyle(fontSize: 18),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }