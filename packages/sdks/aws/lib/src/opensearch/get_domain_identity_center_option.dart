// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainIdentityCenterOption({
  /// Boolean whether IAM Identity Center is enabled for API access.
  required final pulumi.Input<bool> enabledApiAccess,

  /// ARN of the IAM Identity Center instance to create an OpenSearch UI application that uses IAM Identity Center for authentication.
  required final pulumi.Input<String> identityCenterInstanceArn,

  /// Attribute that contains the backend role identifier (such as group name or group ID) in IAM Identity Center.
  required final pulumi.Input<String> rolesKey,

  /// Attribute that contains the subject identifier (such as username, user ID, or email) in IAM Identity Center.
  required final pulumi.Input<String> subjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledApiAccess': enabledApiAccess,
      'identityCenterInstanceArn': identityCenterInstanceArn,
      'rolesKey': rolesKey,
      'subjectKey': subjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledApiAccess: pulumi.decodeInput(
        map['enabledApiAccess'],
        pulumi.decodeBool,
      ),
      identityCenterInstanceArn: pulumi.decodeInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      rolesKey: pulumi.decodeInput(map['rolesKey'], pulumi.decodeString),
      subjectKey: pulumi.decodeInput(map['subjectKey'], pulumi.decodeString),
    );
  }
}
