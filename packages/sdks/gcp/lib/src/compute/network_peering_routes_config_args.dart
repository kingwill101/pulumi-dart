// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_network_peering_routes_config_network_peering_routes_config_args_doc}
/// The set of arguments for NetworkPeeringRoutesConfig.
/// {@endtemplate}
/// {@macro pulumi_compute_network_peering_routes_config_network_peering_routes_config_args_doc}
class const NetworkPeeringRoutesConfigArgs({
  /// Whether to export the custom routes to the peer network.
  required final pulumi.Input<bool> exportCustomRoutes,

  /// Whether subnet routes with public IP range are exported.
  /// IPv4 special-use ranges are always exported to peers and
  /// are not controlled by this field.
  final pulumi.Input<bool?>? exportSubnetRoutesWithPublicIp,

  /// Whether to import the custom routes to the peer network.
  required final pulumi.Input<bool> importCustomRoutes,

  /// Whether subnet routes with public IP range are imported.
  /// IPv4 special-use ranges are always imported from peers and
  /// are not controlled by this field.
  final pulumi.Input<bool?>? importSubnetRoutesWithPublicIp,

  /// The name of the primary network for the peering.
  required final pulumi.Input<String> network,

  /// Name of the peering.
  required final pulumi.Input<String> peering,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportCustomRoutes': exportCustomRoutes,
      'exportSubnetRoutesWithPublicIp': ?exportSubnetRoutesWithPublicIp,
      'importCustomRoutes': importCustomRoutes,
      'importSubnetRoutesWithPublicIp': ?importSubnetRoutesWithPublicIp,
      'network': network,
      'peering': peering,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportCustomRoutes: pulumi.decodeInput(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['exportSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeInput(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['importSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      peering: pulumi.decodeInput(map['peering'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
