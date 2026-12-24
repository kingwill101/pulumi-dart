// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPoints.
class const GetAccessPointsResult({
  /// Set of ARNs.
  final List<String>? arns,
  final String? fileSystemId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of identifiers.
  final List<String>? ids,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'ids': ?ids,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
