// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_data_class_sensitivity_level.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpDataClass resources.
class const ZeroTrustDlpDataClassState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<List<String>?>? dataTags,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? expression,
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<ZeroTrustDlpDataClassSensitivityLevel>?>?
  sensitivityLevels,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'dataTags': ?dataTags,
      'description': ?description,
      'expression': ?expression,
      'name': ?name,
      'sensitivityLevels':
          ?pulumi.Input.mapOptionalInputValue<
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
      dataTags: pulumi.decodeOptionalInput(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sensitivityLevels: pulumi.decodeOptionalInput(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpDataClassSensitivityLevel.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
