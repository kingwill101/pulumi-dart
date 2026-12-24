// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_ref.dart';
import 'extended_location.dart';
import 'management_group.dart';
import 'namespace_dataset.dart';
import 'namespace_event.dart';
import 'namespace_stream.dart';

/// {@template pulumi_deviceregistry_namespace_asset_args_doc}
/// The set of arguments for NamespaceAsset.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_namespace_asset_args_doc}
class const NamespaceAssetArgs({
  /// The name of the asset.
  final pulumi.Input<String?>? assetName,

  /// URIs or type definition IDs.
  final pulumi.Input<List<String>?>? assetTypeRefs,

  /// A set of key-value pairs that contain custom attributes set by the customer.
  final pulumi.Input<dynamic>? attributes,

  /// Array of datasets that are part of the asset. Each dataset describes the data points that make up the set.
  final pulumi.Input<List<NamespaceDataset>?>? datasets,

  /// Stringified JSON that contains connector-specific default configuration for all datasets. Each dataset can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultDatasetsConfiguration,

  /// Default destinations for a dataset.
  final pulumi.Input<List<dynamic>?>? defaultDatasetsDestinations,

  /// Stringified JSON that contains connector-specific default configuration for all events. Each event can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultEventsConfiguration,

  /// Default destinations for an event.
  final pulumi.Input<List<dynamic>?>? defaultEventsDestinations,

  /// Stringified JSON that contains connector-specific default configuration for all management groups. Each management group can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultManagementGroupsConfiguration,

  /// Stringified JSON that contains connector-specific default configuration for all streams. Each stream can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultStreamsConfiguration,

  /// Default destinations for a stream.
  final pulumi.Input<List<dynamic>?>? defaultStreamsDestinations,

  /// Human-readable description of the asset.
  final pulumi.Input<String?>? description,

  /// Reference to the device that provides data for this asset. Must provide device name & endpoint on the device to use.
  required final pulumi.Input<DeviceRef> deviceRef,

  /// Reference to a list of discovered assets. Populated only if the asset has been created from discovery flow. Discovered asset names must be provided.
  final pulumi.Input<List<String>?>? discoveredAssetRefs,

  /// Human-readable display name.
  final pulumi.Input<String?>? displayName,

  /// Asset documentation reference.
  final pulumi.Input<String?>? documentationUri,

  /// Enabled/disabled status of the asset.
  final pulumi.Input<bool?>? enabled,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final pulumi.Input<List<NamespaceEvent>?>? events,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Asset ID provided by the customer.
  final pulumi.Input<String?>? externalAssetId,

  /// Asset hardware revision number.
  final pulumi.Input<String?>? hardwareRevision,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Array of management groups that are part of the asset. Each management group can have a per-group configuration.
  final pulumi.Input<List<ManagementGroup>?>? managementGroups,

  /// Asset manufacturer.
  final pulumi.Input<String?>? manufacturer,

  /// Asset manufacturer URI.
  final pulumi.Input<String?>? manufacturerUri,

  /// Asset model.
  final pulumi.Input<String?>? model,

  /// The name of the namespace.
  required final pulumi.Input<String> namespaceName,

  /// Asset product code.
  final pulumi.Input<String?>? productCode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Asset serial number.
  final pulumi.Input<String?>? serialNumber,

  /// Asset software revision number.
  final pulumi.Input<String?>? softwareRevision,

  /// Array of streams that are part of the asset. Each stream can have a per-stream configuration.
  final pulumi.Input<List<NamespaceStream>?>? streams,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetName': ?assetName,
      'assetTypeRefs': ?assetTypeRefs,
      'attributes': ?attributes,
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<NamespaceDataset, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultDatasetsDestinations': ?defaultDatasetsDestinations,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultEventsDestinations': ?defaultEventsDestinations,
      'defaultManagementGroupsConfiguration':
          ?defaultManagementGroupsConfiguration,
      'defaultStreamsConfiguration': ?defaultStreamsConfiguration,
      'defaultStreamsDestinations': ?defaultStreamsDestinations,
      'description': ?description,
      'deviceRef': pulumi.Input.mapInputValue<DeviceRef, Map<String, dynamic>>(
        deviceRef,
        (value) => value.toMap(),
      ),
      'discoveredAssetRefs': ?discoveredAssetRefs,
      'displayName': ?displayName,
      'documentationUri': ?documentationUri,
      'enabled': ?enabled,
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceEvent>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<NamespaceEvent, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'externalAssetId': ?externalAssetId,
      'hardwareRevision': ?hardwareRevision,
      'location': ?location,
      'managementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementGroup>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<ManagementGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'manufacturer': ?manufacturer,
      'manufacturerUri': ?manufacturerUri,
      'model': ?model,
      'namespaceName': namespaceName,
      'productCode': ?productCode,
      'resourceGroupName': resourceGroupName,
      'serialNumber': ?serialNumber,
      'softwareRevision': ?softwareRevision,
      'streams':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceStream>,
            List<Map<String, dynamic>>
          >(
            streams,
            (value) =>
                pulumi.Input.encodeList<NamespaceStream, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetName: pulumi.decodeOptionalInput(
        map['assetName'],
        pulumi.decodeString,
      ),
      assetTypeRefs: pulumi.decodeOptionalInput(
        map['assetTypeRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => value,
      ),
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, NamespaceDataset.fromMap),
      ),
      defaultDatasetsConfiguration: pulumi.decodeOptionalInput(
        map['defaultDatasetsConfiguration'],
        pulumi.decodeString,
      ),
      defaultDatasetsDestinations: pulumi.decodeOptionalInput(
        map['defaultDatasetsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultEventsConfiguration: pulumi.decodeOptionalInput(
        map['defaultEventsConfiguration'],
        pulumi.decodeString,
      ),
      defaultEventsDestinations: pulumi.decodeOptionalInput(
        map['defaultEventsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultManagementGroupsConfiguration: pulumi.decodeOptionalInput(
        map['defaultManagementGroupsConfiguration'],
        pulumi.decodeString,
      ),
      defaultStreamsConfiguration: pulumi.decodeOptionalInput(
        map['defaultStreamsConfiguration'],
        pulumi.decodeString,
      ),
      defaultStreamsDestinations: pulumi.decodeOptionalInput(
        map['defaultStreamsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceRef: pulumi.decodeObjectInput(map['deviceRef'], DeviceRef.fromMap),
      discoveredAssetRefs: pulumi.decodeOptionalInput(
        map['discoveredAssetRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentationUri: pulumi.decodeOptionalInput(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, NamespaceEvent.fromMap),
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      externalAssetId: pulumi.decodeOptionalInput(
        map['externalAssetId'],
        pulumi.decodeString,
      ),
      hardwareRevision: pulumi.decodeOptionalInput(
        map['hardwareRevision'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementGroups: pulumi.decodeOptionalInput(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(value, ManagementGroup.fromMap),
      ),
      manufacturer: pulumi.decodeOptionalInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      manufacturerUri: pulumi.decodeOptionalInput(
        map['manufacturerUri'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      productCode: pulumi.decodeOptionalInput(
        map['productCode'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      softwareRevision: pulumi.decodeOptionalInput(
        map['softwareRevision'],
        pulumi.decodeString,
      ),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeObjectList(value, NamespaceStream.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
