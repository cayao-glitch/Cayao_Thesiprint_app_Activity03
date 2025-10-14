// Model class for document orders
// Used in Requirement 10 - Form that saves data into local list

class DocumentOrder {
  final String id;
  final String documentType;
  final String customerName;
  final String email;
  final DateTime pickupDate;
  final String pickupTime;
  final int copies;
  final String notes;
  final DateTime createdAt;
  final double totalPrice;
  final String paymentMethod;
  final bool isPaid;

  DocumentOrder({
    required this.id,
    required this.documentType,
    required this.customerName,
    required this.email,
    required this.pickupDate,
    required this.pickupTime,
    required this.copies,
    required this.notes,
    required this.createdAt,
    required this.totalPrice,
    required this.paymentMethod,
    this.isPaid = false,
  });
}
