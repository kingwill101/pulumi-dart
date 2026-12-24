// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_network_profile_advanced_networking.dart';
import 'kubernetes_cluster_network_profile_load_balancer_profile.dart';
import 'kubernetes_cluster_network_profile_nat_gateway_profile.dart';

class const KubernetesClusterNetworkProfile({
  /// An `advancedNetworking` block as defined below.
  final pulumi.Input<KubernetesClusterNetworkProfileAdvancedNetworking?>?
  advancedNetworking,

  /// IP address within the Kubernetes service address range that will be used by cluster service discovery (kube-dns). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? dnsServiceIp,

  /// Specifies a list of IP versions the Kubernetes Cluster will use to assign IP addresses to its nodes and pods. Possible values are `IPv4` and/or `IPv6`. `IPv4` must always be specified. Changing this forces a new resource to be created.
  ///
  /// -&gt;**Note:** To configure dual-stack networking `ipVersions` should be set to `["IPv4", "IPv6"]`.
  ///
  /// -&gt;**Note:** Dual-stack networking requires that the Preview Feature `Microsoft.ContainerService/AKS-EnableDualStack` is enabled and the Resource Provider is re-registered, see [the documentation](https://docs.microsoft.com/azure/aks/configure-kubenet-dual-stack?tabs=azure-cli%2Ckubectl#register-the-aks-enabledualstack-preview-feature) for more information.
  final pulumi.Input<List<String>?>? ipVersions,

  /// A `loadBalancerProfile` block as defined below. This can only be specified when `loadBalancerSku` is set to `standard`. Changing this forces a new resource to be created.
  final pulumi.Input<KubernetesClusterNetworkProfileLoadBalancerProfile?>?
  loadBalancerProfile,

  /// Specifies the SKU of the Load Balancer used for this Kubernetes Cluster. Possible values are `basic` and `standard`. Defaults to `standard`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? loadBalancerSku,

  /// A `natGatewayProfile` block as defined below. This can only be specified when `loadBalancerSku` is set to `standard` and `outboundType` is set to `managedNATGateway` or `userAssignedNATGateway`. Changing this forces a new resource to be created.
  final pulumi.Input<KubernetesClusterNetworkProfileNatGatewayProfile?>?
  natGatewayProfile,

  /// Specifies the data plane used for building the Kubernetes network. Possible values are `azure` and `cilium`. Defaults to `azure`. Disabling this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `networkDataPlane` is set to `cilium`, the `networkPlugin` field can only be set to `azure`.
  ///
  /// &gt; **Note:** When `networkDataPlane` is set to `cilium`, one of either `networkPluginMode = "overlay"` or `podSubnetId` must be specified.
  ///
  /// &gt; **Note:** Upgrading `networkDataPlane` from `azure` to `cilium` is supported and will perform an in-place upgrade by reimaging all nodes in the cluster. Changing from other values will force a new resource to be created. For more information on upgrading to Azure CNI Powered by Cilium see the [product documentation](https://learn.microsoft.com/azure/aks/upgrade-azure-cni).
  final pulumi.Input<String?>? networkDataPlane,

  /// Network mode to be used with Azure CNI. Possible values are `bridge` and `transparent`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `networkMode` can only be set to `bridge` for existing Kubernetes Clusters and cannot be used to provision new Clusters - this will be removed by Azure in the future.
  ///
  /// &gt; **Note:** This property can only be set when `networkPlugin` is set to `azure`.
  final pulumi.Input<String?>? networkMode,

  /// Network plugin to use for networking. Currently supported values are `azure`, `kubenet` and `none`
  ///
  /// &gt; **Note:** When `networkPlugin` is set to `azure` - the `podCidr` field must not be set, unless specifying `networkPluginMode` to `overlay`.
  ///
  /// &gt; **Note:** Changing `networkPlugin` forces a new resource to be created, except when upgrading from `kubenet` to `azure` with `networkPluginMode` set to `overlay`.
  required final pulumi.Input<String> networkPlugin,

  /// Specifies the network plugin mode used for building the Kubernetes network. Possible value is `overlay`.
  ///
  /// &gt; **Note:** When `networkPluginMode` is set to `overlay`, the `networkPlugin` field can only be set to `azure`. When upgrading from Azure CNI without overlay, `podSubnetId` must be specified.
  final pulumi.Input<String?>? networkPluginMode,

  /// Sets up network policy to be used with Azure CNI. [Network policy allows us to control the traffic flow between pods](https://docs.microsoft.com/azure/aks/use-network-policies). Currently supported values are `calico`, `azure` and `cilium`.
  ///
  /// &gt; **Note:** When `networkPolicy` is set to `azure`, the `networkPlugin` field can only be set to `azure`.
  ///
  /// &gt; **Note:** When `networkPolicy` is set to `cilium`, the `networkDataPlane` field must be set to `cilium`.
  ///
  /// &gt; **Note:** Upgrading `networkPolicy` from `azure` or `calico` to `cilium` is supported and will perform an in-place upgrade. Changing from other values will force a new resource to be created.
  final pulumi.Input<String?>? networkPolicy,

  /// The outbound (egress) routing method which should be used for this Kubernetes Cluster. Possible values are `loadBalancer`, `userDefinedRouting`, `managedNATGateway`, `userAssignedNATGateway` and `none`. Defaults to `loadBalancer`.
  ///
  /// &gt; **Note:** For more information on supported `outboundType` migration paths please see the product [documentation](https://learn.microsoft.com/azure/aks/egress-outboundtype#updating-outboundtype-after-cluster-creation).
  final pulumi.Input<String?>? outboundType,

  /// The CIDR to use for pod IP addresses. This field can only be set when `networkPlugin` is set to `kubenet` or `networkPluginMode` is set to `overlay`.
  ///
  /// &gt; **Note:** Once `podCidr` has been set, changing it forces a new resource to be created.
  final pulumi.Input<String?>? podCidr,

  /// A list of CIDRs to use for pod IP addresses. For single-stack networking a single IPv4 CIDR is expected. For dual-stack networking an IPv4 and IPv6 CIDR are expected.
  ///
  /// &gt; **Note:** Once `podCidrs` has been set, changing it forces a new resource to be created.
  final pulumi.Input<List<String>?>? podCidrs,

  /// The Network Range used by the Kubernetes service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? serviceCidr,

  /// A list of CIDRs to use for Kubernetes services. For single-stack networking a single IPv4 CIDR is expected. For dual-stack networking an IPv4 and IPv6 CIDR are expected. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This range should not be used by any network element on or connected to this VNet. Service address CIDR must be smaller than /12. `dockerBridgeCidr`, `dnsServiceIp` and `serviceCidr` should all be empty or all should be set.
  final pulumi.Input<List<String>?>? serviceCidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedNetworking':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNetworkProfileAdvancedNetworking,
            Map<String, dynamic>
          >(advancedNetworking, (value) => value.toMap()),
      'dnsServiceIp': ?dnsServiceIp,
      'ipVersions': ?ipVersions,
      'loadBalancerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNetworkProfileLoadBalancerProfile,
            Map<String, dynamic>
          >(loadBalancerProfile, (value) => value.toMap()),
      'loadBalancerSku': ?loadBalancerSku,
      'natGatewayProfile':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterNetworkProfileNatGatewayProfile,
            Map<String, dynamic>
          >(natGatewayProfile, (value) => value.toMap()),
      'networkDataPlane': ?networkDataPlane,
      'networkMode': ?networkMode,
      'networkPlugin': networkPlugin,
      'networkPluginMode': ?networkPluginMode,
      'networkPolicy': ?networkPolicy,
      'outboundType': ?outboundType,
      'podCidr': ?podCidr,
      'podCidrs': ?podCidrs,
      'serviceCidr': ?serviceCidr,
      'serviceCidrs': ?serviceCidrs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedNetworking: pulumi.decodeOptionalObjectInput(
        map['advancedNetworking'],
        KubernetesClusterNetworkProfileAdvancedNetworking.fromMap,
      ),
      dnsServiceIp: pulumi.decodeOptionalInput(
        map['dnsServiceIp'],
        pulumi.decodeString,
      ),
      ipVersions: pulumi.decodeOptionalInput(
        map['ipVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerProfile: pulumi.decodeOptionalObjectInput(
        map['loadBalancerProfile'],
        KubernetesClusterNetworkProfileLoadBalancerProfile.fromMap,
      ),
      loadBalancerSku: pulumi.decodeOptionalInput(
        map['loadBalancerSku'],
        pulumi.decodeString,
      ),
      natGatewayProfile: pulumi.decodeOptionalObjectInput(
        map['natGatewayProfile'],
        KubernetesClusterNetworkProfileNatGatewayProfile.fromMap,
      ),
      networkDataPlane: pulumi.decodeOptionalInput(
        map['networkDataPlane'],
        pulumi.decodeString,
      ),
      networkMode: pulumi.decodeOptionalInput(
        map['networkMode'],
        pulumi.decodeString,
      ),
      networkPlugin: pulumi.decodeInput(
        map['networkPlugin'],
        pulumi.decodeString,
      ),
      networkPluginMode: pulumi.decodeOptionalInput(
        map['networkPluginMode'],
        pulumi.decodeString,
      ),
      networkPolicy: pulumi.decodeOptionalInput(
        map['networkPolicy'],
        pulumi.decodeString,
      ),
      outboundType: pulumi.decodeOptionalInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      podCidr: pulumi.decodeOptionalInput(map['podCidr'], pulumi.decodeString),
      podCidrs: pulumi.decodeOptionalInput(
        map['podCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceCidr: pulumi.decodeOptionalInput(
        map['serviceCidr'],
        pulumi.decodeString,
      ),
      serviceCidrs: pulumi.decodeOptionalInput(
        map['serviceCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
