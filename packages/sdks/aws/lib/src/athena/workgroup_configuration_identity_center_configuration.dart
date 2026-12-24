// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupConfigurationIdentityCenterConfiguration({
  /// Specifies whether the workgroup is IAM Identity Center supported.
  final pulumi.Input<bool?>? enableIdentityCenter,

  /// The IAM Identity Center instance ARN that the workgroup associates to.
  final pulumi.Input<String?>? identityCenterInstanceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIdentityCenter': ?enableIdentityCenter,
      'identityCenterInstanceArn': ?identityCenterInstanceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIdentityCenter: pulumi.decodeOptionalInput(
        map['enableIdentityCenter'],
        pulumi.decodeBool,
      ),
      identityCenterInstanceArn: pulumi.decodeOptionalInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
