// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication.dart';
import 'extended_location.dart';

/// {@template pulumi_deviceregistry_asset_endpoint_profile_args_doc}
/// The set of arguments for AssetEndpointProfile.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_asset_endpoint_profile_args_doc}
class const AssetEndpointProfileArgs({
  /// Stringified JSON that contains connectivity type specific further configuration (e.g. OPC UA, Modbus, ONVIF).
  final pulumi.Input<String?>? additionalConfiguration,

  /// Asset Endpoint Profile name parameter.
  final pulumi.Input<String?>? assetEndpointProfileName,

  /// Defines the client authentication mechanism to the server.
  final pulumi.Input<Authentication?>? authentication,

  /// Reference to a discovered asset endpoint profile. Populated only if the asset endpoint profile has been created from discovery flow. Discovered asset endpoint profile name must be provided.
  final pulumi.Input<String?>? discoveredAssetEndpointProfileRef,

  /// Defines the configuration for the connector type that is being used with the endpoint profile.
  required final pulumi.Input<String> endpointProfileType,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The local valid URI specifying the network address/DNS name of a southbound device. The scheme part of the targetAddress URI specifies the type of the device. The additionalConfiguration field holds further connector type specific configuration.
  required final pulumi.Input<String> targetAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfiguration': ?additionalConfiguration,
      'assetEndpointProfileName': ?assetEndpointProfileName,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            Authentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'discoveredAssetEndpointProfileRef': ?discoveredAssetEndpointProfileRef,
      'endpointProfileType': endpointProfileType,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'targetAddress': targetAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfiguration: pulumi.decodeOptionalInput(
        map['additionalConfiguration'],
        pulumi.decodeString,
      ),
      assetEndpointProfileName: pulumi.decodeOptionalInput(
        map['assetEndpointProfileName'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        Authentication.fromMap,
      ),
      discoveredAssetEndpointProfileRef: pulumi.decodeOptionalInput(
        map['discoveredAssetEndpointProfileRef'],
        pulumi.decodeString,
      ),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetAddress: pulumi.decodeInput(
        map['targetAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
