// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';

/// {@template pulumi_deviceregistry_discovered_asset_endpoint_profile_args_doc}
/// The set of arguments for DiscoveredAssetEndpointProfile.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_discovered_asset_endpoint_profile_args_doc}
class const DiscoveredAssetEndpointProfileArgs({
  /// Stringified JSON that contains connectivity type specific further configuration (e.g. OPC UA, Modbus, ONVIF).
  final pulumi.Input<String?>? additionalConfiguration,

  /// Discovered Asset Endpoint Profile name parameter.
  final pulumi.Input<String?>? discoveredAssetEndpointProfileName,

  /// Identifier used to detect changes in the asset endpoint profile.
  required final pulumi.Input<String> discoveryId,

  /// Defines the configuration for the connector type that is being used with the endpoint profile.
  required final pulumi.Input<String> endpointProfileType,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of supported authentication methods supported by the target server.
  final pulumi.Input<List<dynamic>?>? supportedAuthenticationMethods,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The local valid URI specifying the network address/DNS name of a southbound device. The scheme part of the targetAddress URI specifies the type of the device. The additionalConfiguration field holds further connector type specific configuration.
  required final pulumi.Input<String> targetAddress,

  /// An integer that is incremented each time the resource is modified.
  required final pulumi.Input<double> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'discoveredAssetEndpointProfileName': ?discoveredAssetEndpointProfileName,
      'discoveryId': discoveryId,
      'endpointProfileType': endpointProfileType,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'supportedAuthenticationMethods': ?supportedAuthenticationMethods,
      'tags': ?tags,
      'targetAddress': targetAddress,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptionalInput(
        map['additionalConfiguration'],
        pulumi.decodeString,
      ),
      discoveredAssetEndpointProfileName: pulumi.decodeOptionalInput(
        map['discoveredAssetEndpointProfileName'],
        pulumi.decodeString,
      ),
      discoveryId: pulumi.decodeInput(map['discoveryId'], pulumi.decodeString),
      endpointProfileType: pulumi.decodeInput(
        map['endpointProfileType'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supportedAuthenticationMethods: pulumi.decodeOptionalInput(
        map['supportedAuthenticationMethods'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetAddress: pulumi.decodeInput(
        map['targetAddress'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeNumber),
    );
  }
}
