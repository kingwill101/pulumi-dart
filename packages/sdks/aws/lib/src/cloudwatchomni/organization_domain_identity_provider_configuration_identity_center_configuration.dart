// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationDomainIdentityProviderConfigurationIdentityCenterConfiguration({
  /// ARN of the IAM Identity Center instance.
  required final pulumi.Input<String> identityCenterInstanceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityCenterInstanceArn': identityCenterInstanceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityCenterInstanceArn: pulumi.decodeInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
