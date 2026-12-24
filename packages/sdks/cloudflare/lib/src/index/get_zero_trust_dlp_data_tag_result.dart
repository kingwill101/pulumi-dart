// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustDlpDataTag.
class const GetZeroTrustDlpDataTagResult({
  final String? accountId,
  final String? categoryId,
  final String? createdAt,
  final String? description,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final String? tagId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'categoryId': ?categoryId,
      'createdAt': ?createdAt,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'tagId': ?tagId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      categoryId: pulumi.decodeOptional(map['categoryId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tagId: pulumi.decodeOptional(map['tagId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
