
enum UserStatusEnum{
  active
}
enum UserType {
  customer('customer', 'Customer'),
  admin('admin', 'Admin');

  final String rawValue;
  final String label;

  const UserType(this.rawValue, this.label);

  static UserType fromRawValue(String value) {
    return UserType.values.firstWhere(
          (e) => e.rawValue.toLowerCase() == value.toLowerCase(),
      orElse: () => UserType.customer,
    );
  }

  static UserType fromLabel(String label) {
    return UserType.values.firstWhere(
          (e) => e.label.toLowerCase() == label.toLowerCase(),
      orElse: () => UserType.customer,
    );
  }
}
enum OrderFilter {
  all('All'),
  pending('Pending'),
  confirmed('Confirmed'),
  preparing('Preparing'),
  ready('Ready'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered'),
  cancelled('Cancelled');

  final String label;
  const OrderFilter(this.label);
}


