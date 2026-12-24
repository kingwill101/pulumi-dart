// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_sensitivity_group_level.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpSensitivityGroup resources.
class const ZeroTrustDlpSensitivityGroupState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? description,
  final pulumi.Input<List<ZeroTrustDlpSensitivityGroupLevel>?>? levels,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? templateId,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'levels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpSensitivityGroupLevel>,
            List<Map<String, dynamic>>
          >(
            levels,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpSensitivityGroupLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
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
      levels: pulumi.decodeOptionalInput(
        map['levels'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpSensitivityGroupLevel.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
