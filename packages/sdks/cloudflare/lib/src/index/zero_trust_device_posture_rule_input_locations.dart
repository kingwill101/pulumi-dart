// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDevicePostureRuleInputLocations({
  /// List of paths to check for client certificate on linux.
  final pulumi.Input<List<String>?>? paths,

  /// List of trust stores to check for client certificate.
  final pulumi.Input<List<String>?>? trustStores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'paths': ?paths, 'trustStores': ?trustStores};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustStores: pulumi.decodeOptionalInput(
        map['trustStores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
