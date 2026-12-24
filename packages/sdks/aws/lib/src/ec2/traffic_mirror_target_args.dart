// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_traffic_mirror_target_traffic_mirror_target_args_doc}
/// The set of arguments for TrafficMirrorTarget.
/// {@endtemplate}
/// {@macro pulumi_ec2_traffic_mirror_target_traffic_mirror_target_args_doc}
class const TrafficMirrorTargetArgs({
  /// A description of the traffic mirror session.
  final pulumi.Input<String?>? description,

  /// The VPC Endpoint ID of the Gateway Load Balancer that is associated with the target.
  final pulumi.Input<String?>? gatewayLoadBalancerEndpointId,

  /// The network interface ID that is associated with the target.
  final pulumi.Input<String?>? networkInterfaceId,

  /// ARN of the Network Load Balancer that is associated with the target.
  final pulumi.Input<String?>? networkLoadBalancerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// **NOTE:** Either `networkInterfaceId` or `networkLoadBalancerArn` should be specified and both should not be specified together
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gatewayLoadBalancerEndpointId': ?gatewayLoadBalancerEndpointId,
      'networkInterfaceId': ?networkInterfaceId,
      'networkLoadBalancerArn': ?networkLoadBalancerArn,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      gatewayLoadBalancerEndpointId: pulumi.decodeOptionalInput(
        map['gatewayLoadBalancerEndpointId'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkLoadBalancerArn: pulumi.decodeOptionalInput(
        map['networkLoadBalancerArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
