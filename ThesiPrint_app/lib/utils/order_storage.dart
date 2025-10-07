// REQUIREMENT 10: Local storage for document orders
// Simple in-memory storage (can be replaced with persistent storage)

import 'dart:async';
import '../models/document_order.dart';

class OrderStorage {
  static final List<DocumentOrder> _orders = [];
  static final StreamController<List<DocumentOrder>> _ordersController =
      StreamController<List<DocumentOrder>>.broadcast();

  // Get stream of orders for real-time updates
  static Stream<List<DocumentOrder>> get ordersStream =>
      _ordersController.stream;

  // Add new order to list
  static void addOrder(DocumentOrder order) {
    _orders.add(order);
    _ordersController.add(List.unmodifiable(_orders));
  }

  // Get all orders
  static List<DocumentOrder> getOrders() {
    return List.unmodifiable(_orders);
  }

  // Remove order by ID
  static void removeOrder(String id) {
    _orders.removeWhere((order) => order.id == id);
    _ordersController.add(List.unmodifiable(_orders));
  }

  static void markOrderAsPaid(String id) {
    final index = _orders.indexWhere((order) => order.id == id);
    if (index != -1) {
      final order = _orders[index];
      _orders[index] = DocumentOrder(
        id: order.id,
        documentType: order.documentType,
        customerName: order.customerName,
        email: order.email,
        pickupDate: order.pickupDate,
        pickupTime: order.pickupTime,
        copies: order.copies,
        notes: order.notes,
        createdAt: order.createdAt,
        totalPrice: order.totalPrice,
        paymentMethod: order.paymentMethod,
        isPaid: true,
      );
      _ordersController.add(List.unmodifiable(_orders));
    }
  }

  // Clear all orders
  static void clearAll() {
    _orders.clear();
    _ordersController.add(List.unmodifiable(_orders));
  }

  // Dispose the stream controller when no longer needed
  static void dispose() {
    _ordersController.close();
  }
}
