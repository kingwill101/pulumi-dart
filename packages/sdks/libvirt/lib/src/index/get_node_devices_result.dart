// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNodeDevices.
class const GetNodeDevicesResult({
  final String? capability,
  final List<String>? devices,
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capability': ?capability,
      'devices': ?devices,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capability: pulumi.decodeOptional(map['capability'], pulumi.decodeString),
      devices: pulumi.decodeOptional(
        map['devices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
