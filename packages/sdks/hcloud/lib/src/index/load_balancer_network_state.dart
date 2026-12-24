// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LoadBalancerNetwork resources.
class const LoadBalancerNetworkState({
  /// Wether the Load Balancer public interface is enabled. Default is `true`.
  final pulumi.Input<bool?>? enablePublicInterface,

  /// IP to assign to the Load Balancer.
  final pulumi.Input<String?>? ip,

  /// ID of the Load Balancer.
  final pulumi.Input<int?>? loadBalancerId,

  /// ID of the Network to attach the Load Balancer to. Using `subnetId` is preferred. Required if `subnetId` is not set. If `subnetId` or `ip` are not set, the Load Balancer will be attached to the last subnet (ordered by `ipRange`).
  final pulumi.Input<int?>? networkId,

  /// ID of the Subnet to attach the Load Balancer to. Required if `networkId` is not set.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePublicInterface': ?enablePublicInterface,
      'ip': ?ip,
      'loadBalancerId': ?loadBalancerId,
      'networkId': ?networkId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePublicInterface: pulumi.decodeOptionalInput(
        map['enablePublicInterface'],
        pulumi.decodeBool,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeInt,
      ),
      networkId: pulumi.decodeOptionalInput(map['networkId'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
