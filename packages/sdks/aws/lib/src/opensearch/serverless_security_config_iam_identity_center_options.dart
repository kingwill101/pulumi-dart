// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessSecurityConfigIamIdentityCenterOptions({
  /// Group attribute for this IAM Identity Center integration. Valid values are `GroupId` and `GroupName`. Defaults to `GroupId`.
  final pulumi.Input<String?>? groupAttribute,

  /// ARN of the IAM Identity Center instance used to integrate with OpenSearch Serverless.
  required final pulumi.Input<String> instanceArn,

  /// User attribute for this IAM Identity Center integration. Valid values are `UserId`, `UserName` and `Email`. Defaults to `UserId`.
  final pulumi.Input<String?>? userAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttribute': ?groupAttribute,
      'instanceArn': instanceArn,
      'userAttribute': ?userAttribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttribute: pulumi.decodeOptionalInput(
        map['groupAttribute'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      userAttribute: pulumi.decodeOptionalInput(
        map['userAttribute'],
        pulumi.decodeString,
      ),
    );
  }
}
