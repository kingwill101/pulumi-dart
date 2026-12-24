// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'l2_connections_properties_edge_site.dart';
import 'l2_connections_properties_ground_station.dart';
import 'l2_connections_properties_ground_station_partner_router.dart';

/// {@template pulumi_orbital_l2_connection_args_doc}
/// The set of arguments for L2Connection.
/// {@endtemplate}
/// {@macro pulumi_orbital_l2_connection_args_doc}
class const L2ConnectionArgs({
  /// A reference to an Microsoft.Orbital/edgeSites resource to route traffic for.
  required final pulumi.Input<L2ConnectionsPropertiesEdgeSite> edgeSite,

  /// A reference to an Microsoft.Orbital/groundStations resource to route traffic for.
  required final pulumi.Input<L2ConnectionsPropertiesGroundStation>
  groundStation,

  /// The name of the partner router to establish a connection to within the ground station.
  required final pulumi.Input<L2ConnectionsPropertiesGroundStationPartnerRouter>
  groundStationPartnerRouter,

  /// L2 Connection name.
  final pulumi.Input<String?>? l2ConnectionName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The unique name of the partner router that cross-connects with the Orbital Edge Router at the edge site.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VLAN ID for the L2 connection.
  required final pulumi.Input<int> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeSite':
          pulumi.Input.mapInputValue<
            L2ConnectionsPropertiesEdgeSite,
            Map<String, dynamic>
          >(edgeSite, (value) => value.toMap()),
      'groundStation':
          pulumi.Input.mapInputValue<
            L2ConnectionsPropertiesGroundStation,
            Map<String, dynamic>
          >(groundStation, (value) => value.toMap()),
      'groundStationPartnerRouter':
          pulumi.Input.mapInputValue<
            L2ConnectionsPropertiesGroundStationPartnerRouter,
            Map<String, dynamic>
          >(groundStationPartnerRouter, (value) => value.toMap()),
      'l2ConnectionName': ?l2ConnectionName,
      'location': ?location,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeSite: pulumi.decodeObjectInput(
        map['edgeSite'],
        L2ConnectionsPropertiesEdgeSite.fromMap,
      ),
      groundStation: pulumi.decodeObjectInput(
        map['groundStation'],
        L2ConnectionsPropertiesGroundStation.fromMap,
      ),
      groundStationPartnerRouter: pulumi.decodeObjectInput(
        map['groundStationPartnerRouter'],
        L2ConnectionsPropertiesGroundStationPartnerRouter.fromMap,
      ),
      l2ConnectionName: pulumi.decodeOptionalInput(
        map['l2ConnectionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
