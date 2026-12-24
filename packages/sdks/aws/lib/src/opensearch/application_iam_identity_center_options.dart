// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationIamIdentityCenterOptions({
  /// Whether IAM Identity Center is enabled or disabled.
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<String?>? iamIdentityCenterApplicationArn,

  /// ARN of the IAM Identity Center instance. Must be between 20 and 2048 characters.
  final pulumi.Input<String?>? iamIdentityCenterInstanceArn,

  /// ARN of the IAM role associated with the IAM Identity Center application. Must be between 20 and 2048 characters and match the pattern for IAM role ARNs.
  final pulumi.Input<String?>? iamRoleForIdentityCenterApplicationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'iamIdentityCenterApplicationArn': ?iamIdentityCenterApplicationArn,
      'iamIdentityCenterInstanceArn': ?iamIdentityCenterInstanceArn,
      'iamRoleForIdentityCenterApplicationArn':
          ?iamRoleForIdentityCenterApplicationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      iamIdentityCenterApplicationArn: pulumi.decodeOptionalInput(
        map['iamIdentityCenterApplicationArn'],
        pulumi.decodeString,
      ),
      iamIdentityCenterInstanceArn: pulumi.decodeOptionalInput(
        map['iamIdentityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      iamRoleForIdentityCenterApplicationArn: pulumi.decodeOptionalInput(
        map['iamRoleForIdentityCenterApplicationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
