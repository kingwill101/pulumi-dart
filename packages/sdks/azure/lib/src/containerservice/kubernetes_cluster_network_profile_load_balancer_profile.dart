// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNetworkProfileLoadBalancerProfile({
  /// The type of the managed inbound Load Balancer Backend Pool. Possible values are `NodeIP` and `NodeIPConfiguration`. Defaults to `NodeIPConfiguration`. See [the documentation](https://learn.microsoft.com/en-us/azure/aks/load-balancer-standard#change-the-inbound-pool-type) for more information.
  final pulumi.Input<String?>? backendPoolType,

  /// The outcome (resource IDs) of the specified arguments.
  final pulumi.Input<List<String>?>? effectiveOutboundIps,

  /// Desired outbound flow idle timeout in minutes for the cluster load balancer. Must be between `4` and `100` inclusive. Defaults to `30`.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// Count of desired managed outbound IPs for the cluster load balancer. Must be between `1` and `100` inclusive.
  final pulumi.Input<int?>? managedOutboundIpCount,

  /// The desired number of IPv6 outbound IPs created and managed by Azure for the cluster load balancer. Must be in the range of 1 to 100 (inclusive). The default value is 0 for single-stack and 1 for dual-stack.
  ///
  /// &gt; **Note:** `managedOutboundIpv6Count` requires dual-stack networking. To enable dual-stack networking the Preview Feature `Microsoft.ContainerService/AKS-EnableDualStack` needs to be enabled and the Resource Provider re-registered, see [the documentation](https://docs.microsoft.com/azure/aks/configure-kubenet-dual-stack?tabs=azure-cli%2Ckubectl#register-the-aks-enabledualstack-preview-feature) for more information.
  final pulumi.Input<int?>? managedOutboundIpv6Count,

  /// The ID of the Public IP Addresses which should be used for outbound communication for the cluster load balancer.
  ///
  /// &gt; **Note:** Set `outboundIpAddressIds` to an empty slice `[]` in order to unlink it from the cluster. Unlinking a `outboundIpAddressIds` will revert the load balancing for the cluster back to a managed one.
  final pulumi.Input<List<String>?>? outboundIpAddressIds,

  /// The ID of the outbound Public IP Address Prefixes which should be used for the cluster load balancer.
  ///
  /// &gt; **Note:** Set `outboundIpPrefixIds` to an empty slice `[]` in order to unlink it from the cluster. Unlinking a `outboundIpPrefixIds` will revert the load balancing for the cluster back to a managed one.
  final pulumi.Input<List<String>?>? outboundIpPrefixIds,

  /// Number of desired SNAT port for each VM in the clusters load balancer. Must be between `0` and `64000` inclusive. Defaults to `0`.
  final pulumi.Input<int?>? outboundPortsAllocated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolType': ?backendPoolType,
      'effectiveOutboundIps': ?effectiveOutboundIps,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'managedOutboundIpCount': ?managedOutboundIpCount,
      'managedOutboundIpv6Count': ?managedOutboundIpv6Count,
      'outboundIpAddressIds': ?outboundIpAddressIds,
      'outboundIpPrefixIds': ?outboundIpPrefixIds,
      'outboundPortsAllocated': ?outboundPortsAllocated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolType: pulumi.decodeOptionalInput(
        map['backendPoolType'],
        pulumi.decodeString,
      ),
      effectiveOutboundIps: pulumi.decodeOptionalInput(
        map['effectiveOutboundIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      managedOutboundIpCount: pulumi.decodeOptionalInput(
        map['managedOutboundIpCount'],
        pulumi.decodeInt,
      ),
      managedOutboundIpv6Count: pulumi.decodeOptionalInput(
        map['managedOutboundIpv6Count'],
        pulumi.decodeInt,
      ),
      outboundIpAddressIds: pulumi.decodeOptionalInput(
        map['outboundIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundIpPrefixIds: pulumi.decodeOptionalInput(
        map['outboundIpPrefixIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outboundPortsAllocated: pulumi.decodeOptionalInput(
        map['outboundPortsAllocated'],
        pulumi.decodeInt,
      ),
    );
  }
}
