// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'off_azure_discovery_source_resource_properties.dart';

/// {@template pulumi_dependencymap_discovery_source_args_doc}
/// The set of arguments for DiscoverySource.
/// {@endtemplate}
/// {@macro pulumi_dependencymap_discovery_source_args_doc}
class const DiscoverySourceArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Maps resource name
  required final pulumi.Input<String> mapName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<OffAzureDiscoverySourceResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// discovery source resource
  final pulumi.Input<String?>? sourceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'mapName': mapName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            OffAzureDiscoverySourceResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sourceName': ?sourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        OffAzureDiscoverySourceResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
