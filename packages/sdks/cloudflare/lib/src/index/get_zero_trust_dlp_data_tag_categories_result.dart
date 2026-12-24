// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_data_tag_categories_result_tag.dart';

class const GetZeroTrustDlpDataTagCategoriesResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetZeroTrustDlpDataTagCategoriesResultTag>>
  tags,
  required final pulumi.Input<String> templateId,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'name': name,
      'tags':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpDataTagCategoriesResultTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpDataTagCategoriesResultTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateId': templateId,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDataTagCategoriesResultTag.fromMap,
        ),
      ),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
