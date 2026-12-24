// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ground_stations_properties_global_communications_site.dart';

/// {@template pulumi_orbital_ground_station_args_doc}
/// The set of arguments for GroundStation.
/// {@endtemplate}
/// {@macro pulumi_orbital_ground_station_args_doc}
class const GroundStationArgs({
  /// Altitude of the ground station.
  final pulumi.Input<double?>? altitudeMeters,

  /// Ground station capabilities.
  required final pulumi.Input<List<dynamic>> capabilities,

  /// City of ground station.
  final pulumi.Input<String?>? city,

  /// A reference to global communications site.
  required final pulumi.Input<GroundStationsPropertiesGlobalCommunicationsSite>
  globalCommunicationsSite,

  /// Ground Station name.
  final pulumi.Input<String?>? groundStationName,

  /// Latitude of the ground station in decimal degrees.
  final pulumi.Input<double?>? latitudeDegrees,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Longitude of the ground station in decimal degrees.
  final pulumi.Input<double?>? longitudeDegrees,

  /// Ground station provider name.
  final pulumi.Input<String?>? providerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'altitudeMeters': ?altitudeMeters,
      'capabilities': capabilities,
      'city': ?city,
      'globalCommunicationsSite':
          pulumi.Input.mapInputValue<
            GroundStationsPropertiesGlobalCommunicationsSite,
            Map<String, dynamic>
          >(globalCommunicationsSite, (value) => value.toMap()),
      'groundStationName': ?groundStationName,
      'latitudeDegrees': ?latitudeDegrees,
      'location': ?location,
      'longitudeDegrees': ?longitudeDegrees,
      'providerName': ?providerName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      altitudeMeters: pulumi.decodeOptionalInput(
        map['altitudeMeters'],
        pulumi.decodeNumber,
      ),
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      globalCommunicationsSite: pulumi.decodeObjectInput(
        map['globalCommunicationsSite'],
        GroundStationsPropertiesGlobalCommunicationsSite.fromMap,
      ),
      groundStationName: pulumi.decodeOptionalInput(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      latitudeDegrees: pulumi.decodeOptionalInput(
        map['latitudeDegrees'],
        pulumi.decodeNumber,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      longitudeDegrees: pulumi.decodeOptionalInput(
        map['longitudeDegrees'],
        pulumi.decodeNumber,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
