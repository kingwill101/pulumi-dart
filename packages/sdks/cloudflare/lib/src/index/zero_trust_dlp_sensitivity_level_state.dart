// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustDlpSensitivityLevel resources.
class const ZeroTrustDlpSensitivityLevelState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? sensitivityGroupId,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'description': ?description,
      'name': ?name,
      'sensitivityGroupId': ?sensitivityGroupId,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sensitivityGroupId: pulumi.decodeOptionalInput(
        map['sensitivityGroupId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
