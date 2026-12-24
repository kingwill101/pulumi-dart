// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_sensitivity_group_level.dart';

/// Result data returned by getZeroTrustDlpSensitivityGroup.
class const GetZeroTrustDlpSensitivityGroupResult({
  final String? accountId,
  final String? createdAt,
  final String? description,

  /// The ID of this resource.
  final String? id,
  final List<GetZeroTrustDlpSensitivityGroupLevel>? levels,
  final String? name,
  final String? sensitivityGroupId,
  final String? templateId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'id': ?id,
      'levels': ?switch (levels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpSensitivityGroupLevel,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'sensitivityGroupId': ?sensitivityGroupId,
      'templateId': ?templateId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      levels: pulumi.decodeOptional(
        map['levels'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpSensitivityGroupLevel.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sensitivityGroupId: pulumi.decodeOptional(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
