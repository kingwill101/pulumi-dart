// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_network_peering_get_network_peering_args_doc}
/// Arguments for getNetworkPeering.
/// {@endtemplate}
/// {@macro pulumi_compute_get_network_peering_get_network_peering_args_doc}
class const GetNetworkPeeringArgs({
  /// Name of the peering.
  required final pulumi.Input<String> name,

  /// The primary network of the peering.
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'network': network};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
