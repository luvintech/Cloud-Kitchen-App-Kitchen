import 'package:cloud_kitchen_app/constants/app_enums.dart';

OrderStatus parseOrderStatus(String status) {
  switch (status) {
    case 'Waiting for approval':
      return OrderStatus.waiting;
    case 'Accepted':
      return OrderStatus.accepted;
    case 'Rejected':
      return OrderStatus.rejected;
    case 'Cancelled':
      return OrderStatus.cancelled;
    case 'Delivered':
      return OrderStatus.delivered;
    default:
      return OrderStatus.waiting;
  }
}
