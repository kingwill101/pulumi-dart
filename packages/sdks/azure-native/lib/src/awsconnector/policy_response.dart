// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Policy
class const PolicyResponse({
  /// The entire contents of the policy that defines permissions. For more information, see [Overview of JSON policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html#access_policies-json).
  final pulumi.Input<dynamic>? policyDocument,

  /// The friendly name (not ARN) identifying the policy.
  final pulumi.Input<String?>? policyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDocument': ?policyDocument,
      'policyName': ?policyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        (value) => value,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
    );
  }
}
