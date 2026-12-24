// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Collection of instances belong to the Service Registry
class const ServiceRegistryInstanceResponse({
  /// Name of the Service Registry instance
  required final pulumi.Input<String> name,

  /// Status of the Service Registry instance
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
