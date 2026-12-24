// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset.dart';
import 'event.dart';
import 'extended_location.dart';
import 'topic.dart';

/// {@template pulumi_deviceregistry_asset_args_doc}
/// The set of arguments for Asset.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_asset_args_doc}
class const AssetArgs({
  /// A reference to the asset endpoint profile (connection information) used by brokers to connect to an endpoint that provides data points for this asset. Must provide asset endpoint profile name.
  required final pulumi.Input<String> assetEndpointProfileRef,

  /// Asset name parameter.
  final pulumi.Input<String?>? assetName,

  /// A set of key-value pairs that contain custom attributes set by the customer.
  final pulumi.Input<dynamic>? attributes,

  /// Array of datasets that are part of the asset. Each dataset describes the data points that make up the set.
  final pulumi.Input<List<Dataset>?>? datasets,

  /// Stringified JSON that contains connector-specific default configuration for all datasets. Each dataset can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultDatasetsConfiguration,

  /// Stringified JSON that contains connector-specific default configuration for all events. Each event can have its own configuration that overrides the default settings here.
  final pulumi.Input<String?>? defaultEventsConfiguration,

  /// Object that describes the default topic information for the asset.
  final pulumi.Input<Topic?>? defaultTopic,

  /// Human-readable description of the asset.
  final pulumi.Input<String?>? description,

  /// Reference to a list of discovered assets. Populated only if the asset has been created from discovery flow. Discovered asset names must be provided.
  final pulumi.Input<List<String>?>? discoveredAssetRefs,

  /// Human-readable display name.
  final pulumi.Input<String?>? displayName,

  /// Reference to the documentation.
  final pulumi.Input<String?>? documentationUri,

  /// Enabled/Disabled status of the asset.
  final pulumi.Input<bool?>? enabled,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final pulumi.Input<List<Event>?>? events,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Asset id provided by the customer.
  final pulumi.Input<String?>? externalAssetId,

  /// Revision number of the hardware.
  final pulumi.Input<String?>? hardwareRevision,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Asset manufacturer name.
  final pulumi.Input<String?>? manufacturer,

  /// Asset manufacturer URI.
  final pulumi.Input<String?>? manufacturerUri,

  /// Asset model name.
  final pulumi.Input<String?>? model,

  /// Asset product code.
  final pulumi.Input<String?>? productCode,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Asset serial number.
  final pulumi.Input<String?>? serialNumber,

  /// Revision number of the software.
  final pulumi.Input<String?>? softwareRevision,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetEndpointProfileRef': assetEndpointProfileRef,
      'assetName': ?assetName,
      'attributes': ?attributes,
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<Dataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) => pulumi.Input.encodeList<Dataset, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultTopic':
          ?pulumi.Input.mapOptionalInputValue<Topic, Map<String, dynamic>>(
            defaultTopic,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'discoveredAssetRefs': ?discoveredAssetRefs,
      'displayName': ?displayName,
      'documentationUri': ?documentationUri,
      'enabled': ?enabled,
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<Event>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) => pulumi.Input.encodeList<Event, Map<String, dynamic>>(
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
      'manufacturer': ?manufacturer,
      'manufacturerUri': ?manufacturerUri,
      'model': ?model,
      'productCode': ?productCode,
      'resourceGroupName': resourceGroupName,
      'serialNumber': ?serialNumber,
      'softwareRevision': ?softwareRevision,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetEndpointProfileRef: pulumi.decodeInput(
        map['assetEndpointProfileRef'],
        pulumi.decodeString,
      ),
      assetName: pulumi.decodeOptionalInput(
        map['assetName'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => value,
      ),
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, Dataset.fromMap),
      ),
      defaultDatasetsConfiguration: pulumi.decodeOptionalInput(
        map['defaultDatasetsConfiguration'],
        pulumi.decodeString,
      ),
      defaultEventsConfiguration: pulumi.decodeOptionalInput(
        map['defaultEventsConfiguration'],
        pulumi.decodeString,
      ),
      defaultTopic: pulumi.decodeOptionalObjectInput(
        map['defaultTopic'],
        Topic.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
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
        (value) => pulumi.decodeObjectList(value, Event.fromMap),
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
      manufacturer: pulumi.decodeOptionalInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      manufacturerUri: pulumi.decodeOptionalInput(
        map['manufacturerUri'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
