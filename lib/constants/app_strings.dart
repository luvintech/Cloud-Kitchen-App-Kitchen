import 'package:cloud_kitchen_app/constants/app_enums.dart';

OrderStatus parseOrderStatus(String status) {
  switch (status.toLowerCase()) {
    case 'waiting':
      return OrderStatus.waiting;
    case 'accepted':
      return OrderStatus.accepted;
    case 'rejected':
      return OrderStatus.rejected;
    case 'cancelled':
      return OrderStatus.cancelled;
    default:
      return OrderStatus.waiting;
  }
}
