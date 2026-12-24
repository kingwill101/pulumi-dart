// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerSubnetMapping({
  /// Allocation ID of the Elastic IP address for an internet-facing load balancer.
  final pulumi.Input<String?>? allocationId,

  /// IPv6 address. You associate IPv6 CIDR blocks with your VPC and choose the subnets where you launch both internet-facing and internal Application Load Balancers or Network Load Balancers.
  final pulumi.Input<String?>? ipv6Address,
  final pulumi.Input<String?>? outpostId,

  /// Private IPv4 address for an internal load balancer.
  final pulumi.Input<String?>? privateIpv4Address,

  /// ID of the subnet of which to attach to the load balancer. You can specify only one subnet per Availability Zone.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'ipv6Address': ?ipv6Address,
      'outpostId': ?outpostId,
      'privateIpv4Address': ?privateIpv4Address,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      outpostId: pulumi.decodeOptionalInput(
        map['outpostId'],
        pulumi.decodeString,
      ),
      privateIpv4Address: pulumi.decodeOptionalInput(
        map['privateIpv4Address'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
