// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_data_class_sensitivity_level.dart';

/// {@template pulumi_index_zero_trust_dlp_data_class_zero_trust_dlp_data_class_args_doc}
/// The set of arguments for ZeroTrustDlpDataClass.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dlp_data_class_zero_trust_dlp_data_class_args_doc}
class const ZeroTrustDlpDataClassArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<List<String>> dataTags,
  final pulumi.Input<String?>? description,
  required final pulumi.Input<String> expression,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<ZeroTrustDlpDataClassSensitivityLevel>>
  sensitivityLevels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'dataTags': dataTags,
      'description': ?description,
      'expression': expression,
      'name': name,
      'sensitivityLevels':
          pulumi.Input.mapInputValue<
            List<ZeroTrustDlpDataClassSensitivityLevel>,
            List<Map<String, dynamic>>
          >(
            sensitivityLevels,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDataClassSensitivityLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      dataTags: pulumi.decodeInput(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sensitivityLevels: pulumi.decodeInput(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpDataClassSensitivityLevel.fromMap,
        ),
      ),
    );
  }
}
