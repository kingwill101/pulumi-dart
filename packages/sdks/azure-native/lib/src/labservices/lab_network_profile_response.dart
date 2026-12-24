// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Profile for how to handle networking for Labs.
class const LabNetworkProfileResponse({
  /// The external load balancer resource id
  final pulumi.Input<String?>? loadBalancerId,

  /// The external public IP resource id
  final pulumi.Input<String?>? publicIpId,

  /// The external subnet resource id
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerId': ?loadBalancerId,
      'publicIpId': ?publicIpId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeString,
      ),
      publicIpId: pulumi.decodeOptionalInput(
        map['publicIpId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
