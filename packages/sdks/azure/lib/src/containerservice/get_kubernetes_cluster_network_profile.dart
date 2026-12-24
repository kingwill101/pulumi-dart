// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterNetworkProfile({
  /// IP address within the Kubernetes service address range used by cluster service discovery (kube-dns).
  required final pulumi.Input<String> dnsServiceIp,

  /// IP address (in CIDR notation) used as the Docker bridge IP address on nodes.
  required final pulumi.Input<String> dockerBridgeCidr,
  required final pulumi.Input<String> loadBalancerSku,

  /// Network plugin used such as `azure` or `kubenet`.
  required final pulumi.Input<String> networkPlugin,

  /// Network policy to be used with Azure CNI. e.g. `calico` or `azure`
  required final pulumi.Input<String> networkPolicy,

  /// The outbound (egress) routing method which is used for cluster egress traffic.
  required final pulumi.Input<String> outboundType,

  /// The CIDR used for pod IP addresses.
  required final pulumi.Input<String> podCidr,

  /// Network range used by the Kubernetes service.
  required final pulumi.Input<String> serviceCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServiceIp': dnsServiceIp,
      'dockerBridgeCidr': dockerBridgeCidr,
      'loadBalancerSku': loadBalancerSku,
      'networkPlugin': networkPlugin,
      'networkPolicy': networkPolicy,
      'outboundType': outboundType,
      'podCidr': podCidr,
      'serviceCidr': serviceCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServiceIp: pulumi.decodeInput(
        map['dnsServiceIp'],
        pulumi.decodeString,
      ),
      dockerBridgeCidr: pulumi.decodeInput(
        map['dockerBridgeCidr'],
        pulumi.decodeString,
      ),
      loadBalancerSku: pulumi.decodeInput(
        map['loadBalancerSku'],
        pulumi.decodeString,
      ),
      networkPlugin: pulumi.decodeInput(
        map['networkPlugin'],
        pulumi.decodeString,
      ),
      networkPolicy: pulumi.decodeInput(
        map['networkPolicy'],
        pulumi.decodeString,
      ),
      outboundType: pulumi.decodeInput(
        map['outboundType'],
        pulumi.decodeString,
      ),
      podCidr: pulumi.decodeInput(map['podCidr'], pulumi.decodeString),
      serviceCidr: pulumi.decodeInput(map['serviceCidr'], pulumi.decodeString),
    );
  }
}
