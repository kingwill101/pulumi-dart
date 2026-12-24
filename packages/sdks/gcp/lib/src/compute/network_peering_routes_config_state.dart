// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkPeeringRoutesConfig resources.
class const NetworkPeeringRoutesConfigState({
  /// Whether to export the custom routes to the peer network.
  final pulumi.Input<bool?>? exportCustomRoutes,

  /// Whether subnet routes with public IP range are exported.
  /// IPv4 special-use ranges are always exported to peers and
  /// are not controlled by this field.
  final pulumi.Input<bool?>? exportSubnetRoutesWithPublicIp,

  /// Whether to import the custom routes to the peer network.
  final pulumi.Input<bool?>? importCustomRoutes,

  /// Whether subnet routes with public IP range are imported.
  /// IPv4 special-use ranges are always imported from peers and
  /// are not controlled by this field.
  final pulumi.Input<bool?>? importSubnetRoutesWithPublicIp,

  /// The name of the primary network for the peering.
  final pulumi.Input<String?>? network,

  /// Name of the peering.
  final pulumi.Input<String?>? peering,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportSubnetRoutesWithPublicIp': ?exportSubnetRoutesWithPublicIp,
      'importCustomRoutes': ?importCustomRoutes,
      'importSubnetRoutesWithPublicIp': ?importSubnetRoutesWithPublicIp,
      'network': ?network,
      'peering': ?peering,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportCustomRoutes: pulumi.decodeOptionalInput(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['exportSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeOptionalInput(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['importSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      peering: pulumi.decodeOptionalInput(map['peering'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
