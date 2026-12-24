// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'l2_connections_properties_response_edge_site.dart';
import 'l2_connections_properties_response_ground_station.dart';
import 'l2_connections_properties_response_ground_station_partner_router.dart';
import 'system_data_response.dart';

/// Result data returned by getL2Connection.
class const GetL2ConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Globally-unique identifier for this connection that is to be used as a circuit ID.
  final String? circuitId,

  /// A reference to an Microsoft.Orbital/edgeSites resource to route traffic for.
  final L2ConnectionsPropertiesResponseEdgeSite? edgeSite,

  /// A reference to an Microsoft.Orbital/groundStations resource to route traffic for.
  final L2ConnectionsPropertiesResponseGroundStation? groundStation,

  /// The name of the partner router to establish a connection to within the ground station.
  final L2ConnectionsPropertiesResponseGroundStationPartnerRouter?
  groundStationPartnerRouter,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The VLAN ID for the L2 connection.
  final int? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'circuitId': ?circuitId,
      'edgeSite': ?edgeSite?.toMap(),
      'groundStation': ?groundStation?.toMap(),
      'groundStationPartnerRouter': ?groundStationPartnerRouter?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      circuitId: pulumi.decodeOptional(map['circuitId'], pulumi.decodeString),
      edgeSite: pulumi.decodeNullableObject(
        map['edgeSite'],
        L2ConnectionsPropertiesResponseEdgeSite.fromMap,
      ),
      groundStation: pulumi.decodeNullableObject(
        map['groundStation'],
        L2ConnectionsPropertiesResponseGroundStation.fromMap,
      ),
      groundStationPartnerRouter: pulumi.decodeNullableObject(
        map['groundStationPartnerRouter'],
        L2ConnectionsPropertiesResponseGroundStationPartnerRouter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
