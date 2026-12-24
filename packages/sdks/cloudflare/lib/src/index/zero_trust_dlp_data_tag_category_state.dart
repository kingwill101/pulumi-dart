// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_data_tag_category_tag.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpDataTagCategory resources.
class const ZeroTrustDlpDataTagCategoryState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<ZeroTrustDlpDataTagCategoryTag>?>? tags,
  final pulumi.Input<String?>? templateId,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'name': ?name,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpDataTagCategoryTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDataTagCategoryTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateId': ?templateId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpDataTagCategoryTag.fromMap,
        ),
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
