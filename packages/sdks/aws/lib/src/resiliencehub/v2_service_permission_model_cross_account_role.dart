// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2ServicePermissionModelCrossAccountRole({
  /// ARN of the IAM Role for the profile.
  required final pulumi.Input<String> crossAccountRoleArn,

  /// External ID used for assuming the cross-account role.
  final pulumi.Input<String?>? externalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRoleArn': crossAccountRoleArn,
      'externalId': ?externalId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRoleArn: pulumi.decodeInput(
        map['crossAccountRoleArn'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
    );
  }
}
