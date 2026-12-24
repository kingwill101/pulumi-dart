// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_profile_response.dart';

/// NetworkProfile represents a network profile.
class const NetworkProfileResponse({
  /// The cluster load balancer profile.
  final pulumi.Input<LoadBalancerProfileResponse?>? loadBalancerProfile,

  /// The OutboundType used for egress traffic.
  final pulumi.Input<String?>? outboundType,

  /// The CIDR used for OpenShift/Kubernetes Pods.
  final pulumi.Input<String?>? podCidr,

  /// Specifies whether subnets are pre-attached with an NSG
  final pulumi.Input<String?>? preconfiguredNSG,

  /// The CIDR used for OpenShift/Kubernetes Services.
  final pulumi.Input<String?>? serviceCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loadBalancerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerProfileResponse,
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
        LoadBalancerProfileResponse.fromMap,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      podCidr: pulumi.decodeOptionalInput(map['podCidr'], pulumi.decodeString),
      preconfiguredNSG: pulumi.decodeOptionalInput(
        map['preconfiguredNSG'],
        pulumi.decodeString,
      ),
      serviceCidr: pulumi.decodeOptionalInput(
        map['serviceCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
