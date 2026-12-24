// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for an individual load balancer to health check.
class const RRSetRoutingPolicyLoadBalancerTargetResponseDnsV1beta2({
  /// The frontend IP address of the load balancer to health check.
  required final pulumi.Input<String> ipAddress,

  /// The protocol of the load balancer to health check.
  required final pulumi.Input<String> ipProtocol,
  required final pulumi.Input<String> kind,

  /// The type of load balancer specified by this target. This value must match the configuration of the load balancer located at the LoadBalancerTarget's IP address, port, and region. Use the following: - *regionalL4ilb*: for a regional internal passthrough Network Load Balancer. - *regionalL7ilb*: for a regional internal Application Load Balancer. - *globalL7ilb*: for a global internal Application Load Balancer.
  required final pulumi.Input<String> loadBalancerType,

  /// The fully qualified URL of the network that the load balancer is attached to. This should be formatted like https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network} .
  required final pulumi.Input<String> networkUrl,

  /// The configured port of the load balancer.
  required final pulumi.Input<String> port,

  /// The project ID in which the load balancer is located.
  required final pulumi.Input<String> project,

  /// The region in which the load balancer is located.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'ipProtocol': ipProtocol,
      'kind': kind,
      'loadBalancerType': loadBalancerType,
      'networkUrl': networkUrl,
      'port': port,
      'project': project,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipProtocol: pulumi.decodeInput(map['ipProtocol'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
