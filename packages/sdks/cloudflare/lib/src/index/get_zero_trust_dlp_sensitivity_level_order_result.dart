// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustDlpSensitivityLevelOrder.
class const GetZeroTrustDlpSensitivityLevelOrderResult({
  final String? accountId,

  /// The ID of this resource.
  final String? id,
  final List<String>? levelIds,
  final String? sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'levelIds': ?levelIds,
      'sensitivityGroupId': ?sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      levelIds: pulumi.decodeOptional(
        map['levelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sensitivityGroupId: pulumi.decodeOptional(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
