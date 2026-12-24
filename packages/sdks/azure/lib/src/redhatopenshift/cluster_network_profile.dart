// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkProfile({
  /// The outbound (egress) routing method. Possible values are `Loadbalancer` and `UserDefinedRouting`. Defaults to `Loadbalancer`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? outboundType,

  /// The CIDR to use for pod IP addresses. Changing this forces a new resource to be created.
  required final pulumi.Input<String> podCidr,

  /// Whether a preconfigured network security group is being used on the subnets. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? preconfiguredNetworkSecurityGroupEnabled,

  /// The network range used by the OpenShift service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundType': ?outboundType,
      'podCidr': podCidr,
      'preconfiguredNetworkSecurityGroupEnabled':
          ?preconfiguredNetworkSecurityGroupEnabled,
      'serviceCidr': serviceCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      podCidr: pulumi.decodeInput(map['podCidr'], pulumi.decodeString),
      preconfiguredNetworkSecurityGroupEnabled: pulumi.decodeOptionalInput(
        map['preconfiguredNetworkSecurityGroupEnabled'],
        pulumi.decodeBool,
      ),
      serviceCidr: pulumi.decodeInput(map['serviceCidr'], pulumi.decodeString),
    );
  }
}
