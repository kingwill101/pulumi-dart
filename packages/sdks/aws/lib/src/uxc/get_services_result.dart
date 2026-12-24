// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getServices.
class const GetServicesResult({
  /// List of AWS service identifiers available in UXC.
  final List<String>? services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'services': ?services};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      services: pulumi.decodeOptional(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
