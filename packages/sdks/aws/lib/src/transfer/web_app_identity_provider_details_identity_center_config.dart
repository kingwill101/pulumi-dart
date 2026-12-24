// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAppIdentityProviderDetailsIdentityCenterConfig({
  /// ARN of the IAM Identity Center application created for the web app.
  final pulumi.Input<String?>? applicationArn,

  /// ARN of the IAM Identity Center used for the web app.
  final pulumi.Input<String?>? instanceArn,

  /// ARN of an identity bearer role for your web app.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'instanceArn': ?instanceArn,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptionalInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
