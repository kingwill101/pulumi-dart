// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustDlpSensitivityLevelOrder resources.
class const ZeroTrustDlpSensitivityLevelOrderState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<List<String>?>? levelIds,
  final pulumi.Input<String?>? sensitivityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'levelIds': ?levelIds,
      'sensitivityGroupId': ?sensitivityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      levelIds: pulumi.decodeOptionalInput(
        map['levelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sensitivityGroupId: pulumi.decodeOptionalInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
