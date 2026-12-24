// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_data_tag_category_tag.dart';

/// Result data returned by getZeroTrustDlpDataTagCategory.
class const GetZeroTrustDlpDataTagCategoryResult({
  final String? accountId,
  final String? categoryId,
  final String? createdAt,
  final String? description,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final List<GetZeroTrustDlpDataTagCategoryTag>? tags,
  final String? templateId,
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
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpDataTagCategoryTag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'templateId': ?templateId,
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
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDataTagCategoryTag.fromMap,
        ),
      ),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
