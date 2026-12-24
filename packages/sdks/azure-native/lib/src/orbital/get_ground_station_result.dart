// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ground_stations_properties_response_global_communications_site.dart';
import 'system_data_response.dart';

/// Result data returned by getGroundStation.
class const GetGroundStationResult({
  /// Altitude of the ground station.
  final double? altitudeMeters,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Ground station capabilities.
  final List<String>? capabilities,

  /// City of ground station.
  final String? city,

  /// A reference to global communications site.
  final GroundStationsPropertiesResponseGlobalCommunicationsSite?
  globalCommunicationsSite,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Latitude of the ground station in decimal degrees.
  final double? latitudeDegrees,

  /// The geo-location where the resource lives
  final String? location,

  /// Longitude of the ground station in decimal degrees.
  final double? longitudeDegrees,

  /// The name of the resource
  final String? name,

  /// Ground station provider name.
  final String? providerName,

  /// Release Status of a ground station.
  final String? releaseMode,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'altitudeMeters': ?altitudeMeters,
      'azureApiVersion': ?azureApiVersion,
      'capabilities': ?capabilities,
      'city': ?city,
      'globalCommunicationsSite': ?globalCommunicationsSite?.toMap(),
      'id': ?id,
      'latitudeDegrees': ?latitudeDegrees,
      'location': ?location,
      'longitudeDegrees': ?longitudeDegrees,
      'name': ?name,
      'providerName': ?providerName,
      'releaseMode': ?releaseMode,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      altitudeMeters: pulumi.decodeOptional(
        map['altitudeMeters'],
        pulumi.decodeNumber,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      capabilities: pulumi.decodeOptional(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      city: pulumi.decodeOptional(map['city'], pulumi.decodeString),
      globalCommunicationsSite: pulumi.decodeNullableObject(
        map['globalCommunicationsSite'],
        GroundStationsPropertiesResponseGlobalCommunicationsSite.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latitudeDegrees: pulumi.decodeOptional(
        map['latitudeDegrees'],
        pulumi.decodeNumber,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      longitudeDegrees: pulumi.decodeOptional(
        map['longitudeDegrees'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      releaseMode: pulumi.decodeOptional(
        map['releaseMode'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
