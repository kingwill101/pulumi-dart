// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_data_class_sensitivity_level.dart';

/// Result data returned by getZeroTrustDlpDataClass.
class const GetZeroTrustDlpDataClassResult({
  final String? accountId,
  final String? createdAt,
  final String? dataClassId,
  final List<String>? dataTags,
  final String? description,
  final String? expression,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final List<GetZeroTrustDlpDataClassSensitivityLevel>? sensitivityLevels,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'dataClassId': ?dataClassId,
      'dataTags': ?dataTags,
      'description': ?description,
      'expression': ?expression,
      'id': ?id,
      'name': ?name,
      'sensitivityLevels': ?switch (sensitivityLevels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpDataClassSensitivityLevel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      dataClassId: pulumi.decodeOptional(
        map['dataClassId'],
        pulumi.decodeString,
      ),
      dataTags: pulumi.decodeOptional(
        map['dataTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sensitivityLevels: pulumi.decodeOptional(
        map['sensitivityLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDataClassSensitivityLevel.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
