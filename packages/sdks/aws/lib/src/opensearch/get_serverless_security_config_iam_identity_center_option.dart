// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessSecurityConfigIamIdentityCenterOption({
  /// Group attribute for this SAML integration.
  required final pulumi.Input<String> groupAttribute,

  /// ARN of the IAM Identity Center instance used to integrate with OpenSearch Serverless.
  required final pulumi.Input<String> instanceArn,

  /// User attribute for this SAML integration.
  required final pulumi.Input<String> userAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttribute': groupAttribute,
      'instanceArn': instanceArn,
      'userAttribute': userAttribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttribute: pulumi.decodeInput(
        map['groupAttribute'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      userAttribute: pulumi.decodeInput(
        map['userAttribute'],
        pulumi.decodeString,
      ),
    );
  }
}
