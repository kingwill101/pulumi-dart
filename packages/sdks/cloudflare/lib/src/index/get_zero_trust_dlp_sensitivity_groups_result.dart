// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_sensitivity_groups_result_level.dart';

class const GetZeroTrustDlpSensitivityGroupsResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> id,
  required final pulumi.Input<List<GetZeroTrustDlpSensitivityGroupsResultLevel>>
  levels,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> templateId,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'description': description,
      'id': id,
      'levels':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpSensitivityGroupsResultLevel>,
            List<Map<String, dynamic>>
          >(
            levels,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpSensitivityGroupsResultLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'templateId': templateId,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      levels: pulumi.decodeInput(
        map['levels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpSensitivityGroupsResultLevel.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
