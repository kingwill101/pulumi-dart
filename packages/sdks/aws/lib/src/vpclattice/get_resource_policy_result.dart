// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResourcePolicy.
class const GetResourcePolicyResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// JSON-encoded string representation of the applied resource policy.
  final String? policy,
  final String? region,
  final String? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'policy': ?policy,
      'region': ?region,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptional(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
