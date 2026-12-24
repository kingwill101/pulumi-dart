// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_response.dart';
import 'api_profile_response.dart';
import 'provider_extended_location_response.dart';
import 'zone_mapping_response.dart';

/// Resource type managed by the resource provider.
class const ProviderResourceTypeResponse({
  /// The aliases that are supported by this resource type.
  final pulumi.Input<List<AliasResponse>?>? aliases,

  /// The API profiles for the resource provider.
  required final pulumi.Input<List<ApiProfileResponse>> apiProfiles,

  /// The API version.
  final pulumi.Input<List<String>?>? apiVersions,

  /// The additional capabilities offered by this resource type.
  final pulumi.Input<String?>? capabilities,

  /// The default API version.
  required final pulumi.Input<String> defaultApiVersion,

  /// The location mappings that are supported by this resource type.
  final pulumi.Input<List<ProviderExtendedLocationResponse>?>? locationMappings,

  /// The collection of locations where this resource type can be created.
  final pulumi.Input<List<String>?>? locations,

  /// The properties.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The resource type.
  final pulumi.Input<String?>? resourceType,
  final pulumi.Input<List<ZoneMappingResponse>?>? zoneMappings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AliasResponse>,
            List<Map<String, dynamic>>
          >(
            aliases,
            (value) =>
                pulumi.Input.encodeList<AliasResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'apiProfiles':
          pulumi.Input.mapInputValue<
            List<ApiProfileResponse>,
            List<Map<String, dynamic>>
          >(
            apiProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  ApiProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiVersions': ?apiVersions,
      'capabilities': ?capabilities,
      'defaultApiVersion': defaultApiVersion,
      'locationMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProviderExtendedLocationResponse>,
            List<Map<String, dynamic>>
          >(
            locationMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ProviderExtendedLocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locations': ?locations,
      'properties': ?properties,
      'resourceType': ?resourceType,
      'zoneMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZoneMappingResponse>,
            List<Map<String, dynamic>>
          >(
            zoneMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ZoneMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeObjectList(value, AliasResponse.fromMap),
      ),
      apiProfiles: pulumi.decodeInput(
        map['apiProfiles'],
        (value) => pulumi.decodeObjectList(value, ApiProfileResponse.fromMap),
      ),
      apiVersions: pulumi.decodeOptionalInput(
        map['apiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        pulumi.decodeString,
      ),
      defaultApiVersion: pulumi.decodeInput(
        map['defaultApiVersion'],
        pulumi.decodeString,
      ),
      locationMappings: pulumi.decodeOptionalInput(
        map['locationMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ProviderExtendedLocationResponse.fromMap,
        ),
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      zoneMappings: pulumi.decodeOptionalInput(
        map['zoneMappings'],
        (value) => pulumi.decodeObjectList(value, ZoneMappingResponse.fromMap),
      ),
    );
  }
}
