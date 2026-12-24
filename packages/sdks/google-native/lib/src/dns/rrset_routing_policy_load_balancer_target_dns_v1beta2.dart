// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_load_balancer_target_ip_protocol_dns_v1beta2.dart';
import 'rrset_routing_policy_load_balancer_target_load_balancer_type_dns_v1beta2.dart';

/// The configuration for an individual load balancer to health check.
class const RRSetRoutingPolicyLoadBalancerTargetDnsV1beta2({
  /// The frontend IP address of the load balancer to health check.
  final pulumi.Input<String?>? ipAddress,

  /// The protocol of the load balancer to health check.
  final pulumi.Input<RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2?>?
  ipProtocol,
  final pulumi.Input<String?>? kind,

  /// The type of load balancer specified by this target. This value must match the configuration of the load balancer located at the LoadBalancerTarget's IP address, port, and region. Use the following: - *regionalL4ilb*: for a regional internal passthrough Network Load Balancer. - *regionalL7ilb*: for a regional internal Application Load Balancer. - *globalL7ilb*: for a global internal Application Load Balancer.
  final pulumi.Input<
    RRSetRoutingPolicyLoadBalancerTargetLoadBalancerTypeDnsV1beta2?
  >?
  loadBalancerType,

  /// The fully qualified URL of the network that the load balancer is attached to. This should be formatted like https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network} .
  final pulumi.Input<String?>? networkUrl,

  /// The configured port of the load balancer.
  final pulumi.Input<String?>? port,

  /// The project ID in which the load balancer is located.
  final pulumi.Input<String?>? project,

  /// The region in which the load balancer is located.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'ipProtocol':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2,
            String
          >(ipProtocol, (value) => value.wireValue),
      'kind': ?kind,
      'loadBalancerType':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyLoadBalancerTargetLoadBalancerTypeDnsV1beta2,
            String
          >(loadBalancerType, (value) => value.wireValue),
      'networkUrl': ?networkUrl,
      'port': ?port,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipProtocol: pulumi.decodeEnumOptionalInput(
        map['ipProtocol'],
        RRSetRoutingPolicyLoadBalancerTargetIpProtocolDnsV1beta2.fromValue,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeEnumOptionalInput(
        map['loadBalancerType'],
        RRSetRoutingPolicyLoadBalancerTargetLoadBalancerTypeDnsV1beta2
            .fromValue,
      ),
      networkUrl: pulumi.decodeOptionalInput(
        map['networkUrl'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
