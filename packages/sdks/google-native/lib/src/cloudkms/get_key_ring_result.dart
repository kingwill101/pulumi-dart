// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKeyRing.
class const GetKeyRingResult({
  /// The time at which this KeyRing was created.
  final String? createTime,

  /// The resource name for the KeyRing in the format `projects/*/locations/*/keyRings/*`.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'createTime': ?createTime, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
