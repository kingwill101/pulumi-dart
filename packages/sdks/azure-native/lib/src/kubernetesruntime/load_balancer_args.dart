// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesruntime_load_balancer_args_doc}
/// The set of arguments for LoadBalancer.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_load_balancer_args_doc}
class const LoadBalancerArgs({
  /// IP Range
  required final pulumi.Input<List<String>> addresses,

  /// Advertise Mode
  required final pulumi.Input<dynamic> advertiseMode,

  /// The list of BGP peers it should advertise to. Null or empty means to advertise to all peers.
  final pulumi.Input<List<String>?>? bgpPeers,

  /// The name of the LoadBalancer
  final pulumi.Input<String?>? loadBalancerName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// A dynamic label mapping to select related services. For instance, if you want to create a load balancer only for services with label "a=b", then please specify {"a": "b"} in the field.
  final pulumi.Input<Map<String, String>?>? serviceSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses': addresses,
      'advertiseMode': advertiseMode,
      'bgpPeers': ?bgpPeers,
      'loadBalancerName': ?loadBalancerName,
      'resourceUri': resourceUri,
      'serviceSelector': ?serviceSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeInput(
        map['addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      advertiseMode: pulumi.decodeInput(map['advertiseMode'], (value) => value),
      bgpPeers: pulumi.decodeOptionalInput(
        map['bgpPeers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancerName: pulumi.decodeOptionalInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      serviceSelector: pulumi.decodeOptionalInput(
        map['serviceSelector'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
