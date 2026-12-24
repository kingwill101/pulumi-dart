// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerSubnetMapping({
  required final pulumi.Input<String> allocationId,
  required final pulumi.Input<String> ipv6Address,
  required final pulumi.Input<String> outpostId,
  required final pulumi.Input<String> privateIpv4Address,
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': allocationId,
      'ipv6Address': ipv6Address,
      'outpostId': outpostId,
      'privateIpv4Address': privateIpv4Address,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      outpostId: pulumi.decodeInput(map['outpostId'], pulumi.decodeString),
      privateIpv4Address: pulumi.decodeInput(
        map['privateIpv4Address'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
