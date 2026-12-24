// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseCa.
class const GetDatabaseCaResult({
  /// The CA certificate used to secure database connections decoded to a string.
  final String? certificate,
  final String? clusterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'clusterId': ?clusterId,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptional(
        map['certificate'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
