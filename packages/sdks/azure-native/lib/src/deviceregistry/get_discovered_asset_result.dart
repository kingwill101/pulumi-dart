// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_dataset_response.dart';
import 'discovered_event_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';
import 'topic_response.dart';

/// Result data returned by getDiscoveredAsset.
class const GetDiscoveredAssetResult({
  /// A reference to the asset endpoint profile (connection information) used by brokers to connect to an endpoint that provides data points for this asset. Must provide asset endpoint profile name.
  final String? assetEndpointProfileRef,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of datasets that are part of the asset. Each dataset spec describes the data points that make up the set.
  final List<DiscoveredDatasetResponse>? datasets,

  /// Stringified JSON that contains connector-specific default configuration for all datasets. Each dataset can have its own configuration that overrides the default settings here.
  final String? defaultDatasetsConfiguration,

  /// Stringified JSON that contains connector-specific default configuration for all events. Each event can have its own configuration that overrides the default settings here.
  final String? defaultEventsConfiguration,

  /// Object that describes the default topic information for the asset.
  final TopicResponse? defaultTopic,

  /// Identifier used to detect changes in the asset.
  final String? discoveryId,

  /// Reference to the documentation.
  final String? documentationUri,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final List<DiscoveredEventResponse>? events,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Revision number of the hardware.
  final String? hardwareRevision,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Asset manufacturer name.
  final String? manufacturer,

  /// Asset manufacturer URI.
  final String? manufacturerUri,

  /// Asset model name.
  final String? model,

  /// The name of the resource
  final String? name,

  /// Asset product code.
  final String? productCode,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Asset serial number.
  final String? serialNumber,

  /// Revision number of the software.
  final String? softwareRevision,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetEndpointProfileRef': ?assetEndpointProfileRef,
      'azureApiVersion': ?azureApiVersion,
      'datasets': ?switch (datasets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiscoveredDatasetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultTopic': ?defaultTopic?.toMap(),
      'discoveryId': ?discoveryId,
      'documentationUri': ?documentationUri,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DiscoveredEventResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'hardwareRevision': ?hardwareRevision,
      'id': ?id,
      'location': ?location,
      'manufacturer': ?manufacturer,
      'manufacturerUri': ?manufacturerUri,
      'model': ?model,
      'name': ?name,
      'productCode': ?productCode,
      'provisioningState': ?provisioningState,
      'serialNumber': ?serialNumber,
      'softwareRevision': ?softwareRevision,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetEndpointProfileRef: pulumi.decodeOptional(
        map['assetEndpointProfileRef'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      datasets: pulumi.decodeOptional(
        map['datasets'],
        (value) =>
            pulumi.decodeObjectList(value, DiscoveredDatasetResponse.fromMap),
      ),
      defaultDatasetsConfiguration: pulumi.decodeOptional(
        map['defaultDatasetsConfiguration'],
        pulumi.decodeString,
      ),
      defaultEventsConfiguration: pulumi.decodeOptional(
        map['defaultEventsConfiguration'],
        pulumi.decodeString,
      ),
      defaultTopic: pulumi.decodeNullableObject(
        map['defaultTopic'],
        TopicResponse.fromMap,
      ),
      discoveryId: pulumi.decodeOptional(
        map['discoveryId'],
        pulumi.decodeString,
      ),
      documentationUri: pulumi.decodeOptional(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptional(
        map['events'],
        (value) =>
            pulumi.decodeObjectList(value, DiscoveredEventResponse.fromMap),
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      hardwareRevision: pulumi.decodeOptional(
        map['hardwareRevision'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      manufacturer: pulumi.decodeOptional(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      manufacturerUri: pulumi.decodeOptional(
        map['manufacturerUri'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptional(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      productCode: pulumi.decodeOptional(
        map['productCode'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptional(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      softwareRevision: pulumi.decodeOptional(
        map['softwareRevision'],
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
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
