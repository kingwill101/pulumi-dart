// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Health Monitor Description
class const HealthMonitorResponse({
  /// Health Monitor Details
  required final pulumi.Input<String> details,

  /// Health Monitor Id
  required final pulumi.Input<String> id,

  /// Health Monitor Name
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': details, 'id': id, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
