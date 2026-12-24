// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZones.
class const GetZonesResult({
  final String? id,

  /// A list of all the Route53 Hosted Zone IDs found.
  final List<String>? ids,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'ids': ?ids};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
