// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_profile.dart';

/// NetworkProfile represents a network profile.
class const NetworkProfile({
  /// The cluster load balancer profile.
  final pulumi.Input<LoadBalancerProfile?>? loadBalancerProfile,

  /// The OutboundType used for egress traffic.
  final pulumi.Input<dynamic>? outboundType,

  /// The CIDR used for OpenShift/Kubernetes Pods.
  final pulumi.Input<String?>? podCidr,

  /// Specifies whether subnets are pre-attached with an NSG
  final pulumi.Input<dynamic>? preconfiguredNSG,

  /// The CIDR used for OpenShift/Kubernetes Services.
  final pulumi.Input<String?>? serviceCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerProfile,
            Map<String, dynamic>
          >(loadBalancerProfile, (value) => value.toMap()),
      'outboundType': ?outboundType,
      'podCidr': ?podCidr,
      'preconfiguredNSG': ?preconfiguredNSG,
      'serviceCidr': ?serviceCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadBalancerProfile: pulumi.decodeOptionalObjectInput(
        map['loadBalancerProfile'],
        LoadBalancerProfile.fromMap,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        (value) => value,
      ),
      podCidr: pulumi.decodeOptionalInput(map['podCidr'], pulumi.decodeString),
      preconfiguredNSG: pulumi.decodeOptionalInput(
        map['preconfiguredNSG'],
        (value) => value,
      ),
      serviceCidr: pulumi.decodeOptionalInput(
        map['serviceCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
