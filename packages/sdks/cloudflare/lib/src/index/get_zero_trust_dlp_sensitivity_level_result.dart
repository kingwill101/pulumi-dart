// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustDlpSensitivityLevel.
class const GetZeroTrustDlpSensitivityLevelResult({
  final String? accountId,
  final String? createdAt,
  final String? description,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final String? sensitivityGroupId,
  final String? sensitivityLevelId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'sensitivityGroupId': ?sensitivityGroupId,
      'sensitivityLevelId': ?sensitivityLevelId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sensitivityGroupId: pulumi.decodeOptional(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
      sensitivityLevelId: pulumi.decodeOptional(
        map['sensitivityLevelId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
