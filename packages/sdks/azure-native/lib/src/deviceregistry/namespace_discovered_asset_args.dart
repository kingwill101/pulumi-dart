// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_ref.dart';
import 'extended_location.dart';
import 'namespace_discovered_dataset.dart';
import 'namespace_discovered_event.dart';
import 'namespace_discovered_management_group.dart';
import 'namespace_discovered_stream.dart';

/// {@template pulumi_deviceregistry_namespace_discovered_asset_args_doc}
/// The set of arguments for NamespaceDiscoveredAsset.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_namespace_discovered_asset_args_doc}
class const NamespaceDiscoveredAssetArgs({
  /// URIs or type definition IDs.
  final pulumi.Input<List<String>?>? assetTypeRefs,

  /// A set of key-value pairs that contain custom attributes.
  final pulumi.Input<dynamic>? attributes,

  /// Array of datasets that are part of the asset. Each dataset spec describes the data points that make up the set.
  final pulumi.Input<List<NamespaceDiscoveredDataset>?>? datasets,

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

  /// Reference to the device that provides data for this asset. Must provide device name & endpoint on the device to use.
  required final pulumi.Input<DeviceRef> deviceRef,

  /// The name of the discovered asset.
  final pulumi.Input<String?>? discoveredAssetName,

  /// Identifier used to detect changes in the asset.
  required final pulumi.Input<String> discoveryId,

  /// Asset documentation reference.
  final pulumi.Input<String?>? documentationUri,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final pulumi.Input<List<NamespaceDiscoveredEvent>?>? events,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Asset hardware revision number.
  final pulumi.Input<String?>? hardwareRevision,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Array of management groups that are part of the asset. Each management group can have a per-group configuration.
  final pulumi.Input<List<NamespaceDiscoveredManagementGroup>?>?
  managementGroups,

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
  final pulumi.Input<List<NamespaceDiscoveredStream>?>? streams,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// An integer that is incremented each time the resource is modified.
  required final pulumi.Input<double> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetTypeRefs': ?assetTypeRefs,
      'attributes': ?attributes,
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultDatasetsDestinations': ?defaultDatasetsDestinations,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultEventsDestinations': ?defaultEventsDestinations,
      'defaultManagementGroupsConfiguration':
          ?defaultManagementGroupsConfiguration,
      'defaultStreamsConfiguration': ?defaultStreamsConfiguration,
      'defaultStreamsDestinations': ?defaultStreamsDestinations,
      'deviceRef': pulumi.Input.mapInputValue<DeviceRef, Map<String, dynamic>>(
        deviceRef,
        (value) => value.toMap(),
      ),
      'discoveredAssetName': ?discoveredAssetName,
      'discoveryId': discoveryId,
      'documentationUri': ?documentationUri,
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredEvent>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredEvent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'hardwareRevision': ?hardwareRevision,
      'location': ?location,
      'managementGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredManagementGroup>,
            List<Map<String, dynamic>>
          >(
            managementGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredManagementGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
            List<NamespaceDiscoveredStream>,
            List<Map<String, dynamic>>
          >(
            streams,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredStream,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        (value) =>
            pulumi.decodeObjectList(value, NamespaceDiscoveredDataset.fromMap),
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
      deviceRef: pulumi.decodeObjectInput(map['deviceRef'], DeviceRef.fromMap),
      discoveredAssetName: pulumi.decodeOptionalInput(
        map['discoveredAssetName'],
        pulumi.decodeString,
      ),
      discoveryId: pulumi.decodeInput(map['discoveryId'], pulumi.decodeString),
      documentationUri: pulumi.decodeOptionalInput(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) =>
            pulumi.decodeObjectList(value, NamespaceDiscoveredEvent.fromMap),
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredManagementGroup.fromMap,
        ),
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
        (value) =>
            pulumi.decodeObjectList(value, NamespaceDiscoveredStream.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeNumber),
    );
  }
}
