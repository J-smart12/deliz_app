import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/order_controller.dart';
import '../models/models.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final orderController = Get.put(OrderController());
    final Order order = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text('Track Order', style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Map Section (Placeholder)
            Container(
              height: 250,
              color: Colors.grey[200],
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map, size: 80, color: Colors.grey),
                    SizedBox(height: 8),
                    Text('Map Integration', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            // Order Status
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Heading your way',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '08:46 AM',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  SizedBox(height: 20),
                  // Status Timeline
                  _StatusTimeline(
                    status: order.status,
                  ),
                  SizedBox(height: 24),
                  // Driver Info
                  if (order.driverName != null) ...[
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Icon(Icons.person, color: Colors.grey),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  order.driverName!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Your Delivery Partner',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.phone, color: Color(0xFFE91E63)),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                  // Order Summary
                  Text(
                    'Order Summary',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Column(
                    children: order.items.map((item) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(item.productName),
                            Text(
                              'x${item.quantity}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 20),
                  // Buttons
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFE91E63),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Order Received',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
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

class _StatusTimeline extends StatelessWidget {
  final String status;

  const _StatusTimeline({required this.status});

  @override
  Widget build(BuildContext context) {
    final statuses = ['pending', 'confirmed', 'preparing', 'on_the_way', 'delivered'];
    final currentIndex = statuses.indexOf(status);

    return Column(
      children: [
        for (int i = 0; i < statuses.length; i++) ...[
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: i <= currentIndex ? Color(0xFFE91E63) : Colors.grey[300],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: i <= currentIndex
                        ? Icon(Icons.check, size: 14, color: Colors.white)
                        : null,
                  ),
                  if (i < statuses.length - 1)
                    Container(
                      width: 2,
                      height: 30,
                      color: i < currentIndex ? Color(0xFFE91E63) : Colors.grey[300],
                    ),
                ],
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getStatusLabel(statuses[i]),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: i <= currentIndex ? Colors.black : Colors.grey,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    _getStatusTime(statuses[i]),
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          if (i < statuses.length - 1) SizedBox(height: 8),
        ],
      ],
    );
  }

  String _getStatusLabel(String status) {
    final labels = {
      'pending': 'Order Placed',
      'confirmed': 'Order Confirmed',
      'preparing': 'Preparing',
      'on_the_way': 'On The Way',
      'delivered': 'Delivered',
    };
    return labels[status] ?? status;
  }

  String _getStatusTime(String status) {
    final times = {
      'pending': '08:46 AM',
      'confirmed': '08:48 AM',
      'preparing': '08:52 AM',
      'on_the_way': '09:15 AM',
      'delivered': 'Estimated 09:30 AM',
    };
    return times[status] ?? '';
  }
}
