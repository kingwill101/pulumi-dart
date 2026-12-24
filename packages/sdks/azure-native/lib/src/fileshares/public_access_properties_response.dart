// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The set of properties for control public access.
class const PublicAccessPropertiesResponse({
  /// The allowed set of subnets when access is restricted.
  final pulumi.Input<List<String>?>? allowedSubnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedSubnets': ?allowedSubnets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedSubnets: pulumi.decodeOptionalInput(
        map['allowedSubnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
