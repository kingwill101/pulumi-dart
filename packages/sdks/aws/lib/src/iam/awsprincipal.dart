// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// When you use an AWS account identifier as the principal in a policy, the permissions in the policy statement can be granted to all identities contained in that account. This includes IAM users and roles in that account.
class const AWSPrincipal({
  /// AWS account identifier or ARN.
  required final pulumi.Input<dynamic> aWS,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'AWS': aWS};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(aWS: pulumi.decodeInput(map['AWS'], (value) => value));
  }
}
