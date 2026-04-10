import 'package:freezed_annotation/freezed_annotation.dart';

enum OrderStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('accepted')
  accepted,
  @JsonValue('rejected')
  rejected,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}

enum VerificationStatus {
  @JsonValue('unverified')
  unverified,
  @JsonValue('pending')
  pending,
  @JsonValue('verified')
  verified,
  @JsonValue('rejected')
  rejected,
}

enum NotificationType {
  @JsonValue('new_review')
  newReview,
  @JsonValue('new_request')
  newRequest,
  @JsonValue('order_update')
  orderUpdate,
}

enum UserRole {
  @JsonValue('customer')
  customer,
  @JsonValue('craftsman')
  craftsman,
  @JsonValue('admin')
  admin,
}
