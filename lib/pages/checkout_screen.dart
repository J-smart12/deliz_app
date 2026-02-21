import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int selectedPaymentMethod = 0;
  String deliveryAddress = '123 Main Street, Apt 4B';
  double subtotal = 51.00;
  double deliveryFee = 50.0;
  late double tax;

  @override
  void initState() {
    super.initState();
    tax = subtotal * 0.05;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text('Checkout', style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              _SectionTitle('Delivery Address'),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.location_on, color: Color(0xFFE91E63)),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Home',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            deliveryAddress,
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.edit, size: 18, color: Colors.grey),
                  ],
                ),
              ),
              SizedBox(height: 24),
              // Payment Method
              _SectionTitle('Payment Method'),
              SizedBox(height: 12),
              _PaymentMethodCard(
                title: 'Card',
                subtitle: '**** **** **** 1234',
                icon: Icons.credit_card,
                selected: selectedPaymentMethod == 0,
                onTap: () => setState(() => selectedPaymentMethod = 0),
              ),
              SizedBox(height: 12),
              _PaymentMethodCard(
                title: 'Apple Pay',
                subtitle: 'Fast checkout',
                icon: Icons.apple,
                selected: selectedPaymentMethod == 1,
                onTap: () => setState(() => selectedPaymentMethod = 1),
              ),
              SizedBox(height: 12),
              _PaymentMethodCard(
                title: 'Google Pay',
                subtitle: 'Fast checkout',
                icon: Icons.g_mobiledata,
                selected: selectedPaymentMethod == 2,
                onTap: () => setState(() => selectedPaymentMethod = 2),
              ),
              SizedBox(height: 12),
              _PaymentMethodCard(
                title: 'Cash',
                subtitle: 'Pay on delivery',
                icon: Icons.money,
                selected: selectedPaymentMethod == 3,
                onTap: () => setState(() => selectedPaymentMethod = 3),
              ),
              SizedBox(height: 24),
              // Order Summary
              _SectionTitle('Order Summary'),
              SizedBox(height: 12),
              _SummaryRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
              SizedBox(height: 8),
              _SummaryRow('Delivery Fee', '\$${deliveryFee.toStringAsFixed(2)}'),
              SizedBox(height: 8),
              _SummaryRow('Tax', '\$${tax.toStringAsFixed(2)}'),
              SizedBox(height: 12),
              Divider(),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '\$${(subtotal + deliveryFee + tax).toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE91E63),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24),
              // Place Order Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    Get.snackbar('Success', 'Order placed successfully');
                    Get.offNamed('/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE91E63),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Place Order',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentMethodCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? Color(0xFFE91E63) : Colors.grey[300]!,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
          color: selected ? Color(0xFFE91E63).withOpacity(0.05) : Colors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: Color(0xFFE91E63)),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
            if (selected)
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: Color(0xFFE91E63),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.check, size: 12, color: Colors.white),
              ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
