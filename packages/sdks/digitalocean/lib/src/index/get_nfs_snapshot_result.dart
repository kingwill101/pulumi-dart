// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNfsSnapshot.
class const GetNfsSnapshotResult({
  final String? createdAt,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? nameRegex,
  final String? region,
  final String? shareId,
  final int? size,
  final int? status,
  final List<String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'id': ?id,
      'name': ?name,
      'nameRegex': ?nameRegex,
      'region': ?region,
      'shareId': ?shareId,
      'size': ?size,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
