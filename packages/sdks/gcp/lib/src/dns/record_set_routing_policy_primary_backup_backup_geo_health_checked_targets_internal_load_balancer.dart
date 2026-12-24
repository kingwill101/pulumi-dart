// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordSetRoutingPolicyPrimaryBackupBackupGeoHealthCheckedTargetsInternalLoadBalancer({
  /// The frontend IP address of the load balancer.
  required final pulumi.Input<String> ipAddress,

  /// The configured IP protocol of the load balancer. This value is case-sensitive. Possible values: ["tcp", "udp"]
  required final pulumi.Input<String> ipProtocol,

  /// The type of load balancer. This value is case-sensitive. Possible values: ["regionalL4ilb", "regionalL7ilb", "globalL7ilb"]
  final pulumi.Input<String?>? loadBalancerType,

  /// The fully qualified url of the network in which the load balancer belongs. This should be formatted like `projects/{project}/global/networks/{network}` or `https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}`.
  required final pulumi.Input<String> networkUrl,

  /// The configured port of the load balancer.
  required final pulumi.Input<String> port,

  /// The ID of the project in which the load balancer belongs.
  required final pulumi.Input<String> project,

  /// The region of the load balancer. Only needed for regional load balancers.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'ipProtocol': ipProtocol,
      'loadBalancerType': ?loadBalancerType,
      'networkUrl': networkUrl,
      'port': port,
      'project': project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipProtocol: pulumi.decodeInput(map['ipProtocol'], pulumi.decodeString),
      loadBalancerType: pulumi.decodeOptionalInput(
        map['loadBalancerType'],
        pulumi.decodeString,
      ),
      networkUrl: pulumi.decodeInput(map['networkUrl'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
