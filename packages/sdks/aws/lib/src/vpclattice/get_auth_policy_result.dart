// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthPolicy.
class const GetAuthPolicyResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? policy,
  final String? region,
  final String? resourceIdentifier,
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'policy': ?policy,
      'region': ?region,
      'resourceIdentifier': ?resourceIdentifier,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceIdentifier: pulumi.decodeOptional(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
