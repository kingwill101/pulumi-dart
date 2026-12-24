// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_data_classes_result_sensitivity_level.dart';

class const GetZeroTrustDlpDataClassesResult({
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<List<String>> dataTags,
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> expression,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<
    List<GetZeroTrustDlpDataClassesResultSensitivityLevel>
  >
  sensitivityLevels,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'dataTags': dataTags,
      'description': description,
      'expression': expression,
      'id': id,
      'name': name,
      'sensitivityLevels':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpDataClassesResultSensitivityLevel>,
            List<Map<String, dynamic>>
          >(
            sensitivityLevels,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpDataClassesResultSensitivityLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dataTags: pulumi.decodeInput(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sensitivityLevels: pulumi.decodeInput(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDataClassesResultSensitivityLevel.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
