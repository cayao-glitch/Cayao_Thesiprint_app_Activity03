import 'package:flutter/material.dart';
import '../models/document_order.dart';
import '../utils/order_storage.dart';

class NewOrderScreen extends StatefulWidget {
  const NewOrderScreen({super.key});

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  final _formKey =
      GlobalKey<FormState>(); // REQUIREMENT 4: GlobalKey for form management

  // Controllers - REQUIREMENT 9: Text controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  // REQUIREMENT 7: Dropdown values
  String? _selectedDocumentType;
  final Map<String, double> _documentPrices = {
    'Thesis Printing': 5.0,
    'Thesis Binding': 15.0,
    'Research Paper': 3.0,
    'Dissertation': 8.0,
    'Project Report': 4.0,
    'General Printing': 2.0,
  };

  // REQUIREMENT 8: Date and time values
  DateTime? _selectedDate;
  String? _selectedTime;

  int _copies = 1;

  String? _selectedPaymentMethod;
  final List<String> _paymentMethods = [
    'Cash',
    'Credit Card',
    'Debit Card',
    'GCash',
    'PayMaya',
  ];

  String? _attachedFileName;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double _calculateTotalPrice() {
    if (_selectedDocumentType == null) return 0.0;
    return (_documentPrices[_selectedDocumentType] ?? 0.0) * _copies;
  }

  // REQUIREMENT 8: Date picker
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF000000),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // REQUIREMENT 8: Time picker
  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF000000),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked.format(context);
      });
    }
  }

  // REQUIREMENT 10: Submit and save to local list
  void _submitOrder() {
    if (_formKey.currentState!.validate()) {
      if (_selectedDocumentType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a document type'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      if (_selectedDate == null || _selectedTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select pickup date and time'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }
      if (_selectedPaymentMethod == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a payment method'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Create new order
      final order = DocumentOrder(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        documentType: _selectedDocumentType!,
        customerName: _nameController.text,
        email: _emailController.text,
        pickupDate: _selectedDate!,
        pickupTime: _selectedTime!,
        copies: _copies,
        notes: _notesController.text,
        createdAt: DateTime.now(),
        totalPrice: _calculateTotalPrice(),
        paymentMethod: _selectedPaymentMethod!,
        isPaid: false,
      );

      // Save to storage
      OrderStorage.addOrder(order);

      _nameController.clear();
      _emailController.clear();
      _notesController.clear();
      setState(() {
        _selectedDocumentType = null;
        _selectedDate = null;
        _selectedTime = null;
        _selectedPaymentMethod = null;
        _copies = 1;
        _attachedFileName = null;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order submitted successfully! Scroll down to view.'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  void _pickFile() {
    // This is a placeholder for file picking functionality
    // In a real app, you would use file_picker package
    setState(() {
      _attachedFileName = 'sample_document.pdf';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('File attachment feature (UI only)'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NEW ORDER'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                children: [
                  const Text(
                    'Document Order Form',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Fill in the details for your printing order',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF808080),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // REQUIREMENT 7: Dropdown for document type
                  DropdownButtonFormField<String>(
                    value: _selectedDocumentType,
                    decoration: const InputDecoration(
                      labelText: 'Document Type',
                      prefixIcon: Icon(Icons.description),
                    ),
                    isExpanded: true, // Added to prevent overflow
                    items: _documentPrices.keys.map((String type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                type,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              ' - \$${_documentPrices[type]!.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD4AF37),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedDocumentType = newValue;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a document type';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // REQUIREMENT 1 & 9: Customer name with controller
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Customer Name',
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // REQUIREMENT 3: Email validation
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Number of copies
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Number of Copies',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          if (_copies > 1) {
                            setState(() {
                              _copies--;
                            });
                          }
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '$_copies',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () {
                          setState(() {
                            _copies++;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Document Attachment',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    leading: const Icon(Icons.attach_file),
                    title: Text(
                      _attachedFileName ?? 'Attach Document for Printing',
                      style: TextStyle(
                        color: _attachedFileName != null
                            ? Colors.black
                            : Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: _attachedFileName != null
                        ? IconButton(
                            icon: const Icon(Icons.close, size: 20),
                            onPressed: () {
                              setState(() {
                                _attachedFileName = null;
                              });
                            },
                          )
                        : const Icon(Icons.upload_file, size: 20),
                    onTap: _pickFile,
                  ),
                  const SizedBox(height: 8),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Note: File attachment is for UI demonstration only',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF808080),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // REQUIREMENT 8: Pickup Schedule
                  const Text(
                    'Pickup Schedule',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    leading: const Icon(Icons.calendar_today),
                    title: Text(
                      _selectedDate == null
                          ? 'Select Pickup Date'
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: _selectDate,
                  ),
                  const SizedBox(height: 12),

                  ListTile(
                    tileColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                    leading: const Icon(Icons.access_time),
                    title: Text(
                      _selectedTime == null
                          ? 'Select Pickup Time'
                          : _selectedTime!,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: _selectTime,
                  ),
                  const SizedBox(height: 24),

                  // REQUIREMENT 9: Notes with text controller
                  TextFormField(
                    controller: _notesController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Additional Notes (Optional)',
                      hintText: 'Any special instructions or requirements...',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Payment Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    value: _selectedPaymentMethod,
                    decoration: const InputDecoration(
                      labelText: 'Payment Method',
                      prefixIcon: Icon(Icons.payment),
                    ),
                    isExpanded: true, // Added to prevent overflow
                    items: _paymentMethods.map((String method) {
                      return DropdownMenuItem<String>(
                        value: method,
                        child: Text(
                          method,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        _selectedPaymentMethod = newValue;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a payment method';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5DC),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFFD4AF37)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Price:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        Text(
                          '\$${_calculateTotalPrice().toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD4AF37),
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Submit button
                  ElevatedButton(
                    onPressed: _submitOrder,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'SUBMIT ORDER',
                      style: TextStyle(
                        fontSize: 16,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
            const Divider(thickness: 2),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Submitted Orders',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Display orders from storage
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: StreamBuilder<List<DocumentOrder>>(
                stream: OrderStorage.ordersStream,
                initialData: OrderStorage.getOrders(),
                builder: (context, snapshot) {
                  final orders = snapshot.data ?? [];

                  if (orders.isEmpty) {
                    return Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: const Center(
                        child: Text(
                          'No orders submitted yet',
                          style: TextStyle(
                            color: Color(0xFF808080),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: orders.map((order) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: const Color(0xFFD4AF37)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    order.documentType,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: order.isPaid
                                        ? Colors.green
                                        : Colors.orange,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    order.isPaid ? 'PAID' : 'PENDING',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Customer: ${order.customerName}',
                              style: const TextStyle(fontSize: 14),
                            ),
                            Text(
                              'Email: ${order.email}',
                              style: const TextStyle(fontSize: 14),
                            ),
                            Text(
                              'Copies: ${order.copies}',
                              style: const TextStyle(fontSize: 14),
                            ),
                            Text(
                              'Pickup: ${order.pickupDate.day}/${order.pickupDate.month}/${order.pickupDate.year} at ${order.pickupTime}',
                              style: const TextStyle(fontSize: 14),
                            ),
                            if (order.notes.isNotEmpty)
                              Text(
                                'Notes: ${order.notes}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF808080),
                                ),
                              ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total: \$${order.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFD4AF37),
                                  ),
                                ),
                                Text(
                                  'Payment: ${order.paymentMethod}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
