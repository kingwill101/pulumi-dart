// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHostedZoneId.
class const GetHostedZoneIdResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? loadBalancerType,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'loadBalancerType': ?loadBalancerType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeOptional(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
