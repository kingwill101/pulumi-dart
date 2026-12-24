// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDirectoryObject.
class const GetDirectoryObjectResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? objectId,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'objectId': ?objectId, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
