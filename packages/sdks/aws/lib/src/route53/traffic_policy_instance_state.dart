// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrafficPolicyInstance resources.
class const TrafficPolicyInstanceState({
  /// ARN of the traffic policy instance.
  final pulumi.Input<String?>? arn,

  /// ID of the hosted zone that you want Amazon Route 53 to create resource record sets in by using the configuration in a traffic policy.
  final pulumi.Input<String?>? hostedZoneId,

  /// Domain name for which Amazon Route 53 responds to DNS queries by using the resource record sets that Route 53 creates for this traffic policy instance.
  final pulumi.Input<String?>? name,

  /// ID of the traffic policy that you want to use to create resource record sets in the specified hosted zone.
  final pulumi.Input<String?>? trafficPolicyId,

  /// Version of the traffic policy
  final pulumi.Input<int?>? trafficPolicyVersion,

  /// TTL that you want Amazon Route 53 to assign to all the resource record sets that it creates in the specified hosted zone.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'hostedZoneId': ?hostedZoneId,
      'name': ?name,
      'trafficPolicyId': ?trafficPolicyId,
      'trafficPolicyVersion': ?trafficPolicyVersion,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trafficPolicyId: pulumi.decodeOptionalInput(
        map['trafficPolicyId'],
        pulumi.decodeString,
      ),
      trafficPolicyVersion: pulumi.decodeOptionalInput(
        map['trafficPolicyVersion'],
        pulumi.decodeInt,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
