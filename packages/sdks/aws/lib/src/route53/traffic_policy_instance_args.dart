// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_traffic_policy_instance_traffic_policy_instance_args_doc}
/// The set of arguments for TrafficPolicyInstance.
/// {@endtemplate}
/// {@macro pulumi_route53_traffic_policy_instance_traffic_policy_instance_args_doc}
class const TrafficPolicyInstanceArgs({
  /// ID of the hosted zone that you want Amazon Route 53 to create resource record sets in by using the configuration in a traffic policy.
  required final pulumi.Input<String> hostedZoneId,

  /// Domain name for which Amazon Route 53 responds to DNS queries by using the resource record sets that Route 53 creates for this traffic policy instance.
  final pulumi.Input<String?>? name,

  /// ID of the traffic policy that you want to use to create resource record sets in the specified hosted zone.
  required final pulumi.Input<String> trafficPolicyId,

  /// Version of the traffic policy
  required final pulumi.Input<int> trafficPolicyVersion,

  /// TTL that you want Amazon Route 53 to assign to all the resource record sets that it creates in the specified hosted zone.
  required final pulumi.Input<int> ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostedZoneId': hostedZoneId,
      'name': ?name,
      'trafficPolicyId': trafficPolicyId,
      'trafficPolicyVersion': trafficPolicyVersion,
      'ttl': ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trafficPolicyId: pulumi.decodeInput(
        map['trafficPolicyId'],
        pulumi.decodeString,
      ),
      trafficPolicyVersion: pulumi.decodeInput(
        map['trafficPolicyVersion'],
        pulumi.decodeInt,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
