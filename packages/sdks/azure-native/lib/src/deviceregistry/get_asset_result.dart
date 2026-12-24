// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_status_response.dart';
import 'dataset_response.dart';
import 'event_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';
import 'topic_response.dart';

/// Result data returned by getAsset.
class const GetAssetResult({
  /// A reference to the asset endpoint profile (connection information) used by brokers to connect to an endpoint that provides data points for this asset. Must provide asset endpoint profile name.
  final String? assetEndpointProfileRef,

  /// A set of key-value pairs that contain custom attributes set by the customer.
  final dynamic attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of datasets that are part of the asset. Each dataset describes the data points that make up the set.
  final List<DatasetResponse>? datasets,

  /// Stringified JSON that contains connector-specific default configuration for all datasets. Each dataset can have its own configuration that overrides the default settings here.
  final String? defaultDatasetsConfiguration,

  /// Stringified JSON that contains connector-specific default configuration for all events. Each event can have its own configuration that overrides the default settings here.
  final String? defaultEventsConfiguration,

  /// Object that describes the default topic information for the asset.
  final TopicResponse? defaultTopic,

  /// Human-readable description of the asset.
  final String? description,

  /// Reference to a list of discovered assets. Populated only if the asset has been created from discovery flow. Discovered asset names must be provided.
  final List<String>? discoveredAssetRefs,

  /// Human-readable display name.
  final String? displayName,

  /// Reference to the documentation.
  final String? documentationUri,

  /// Enabled/Disabled status of the asset.
  final bool? enabled,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final List<EventResponse>? events,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Asset id provided by the customer.
  final String? externalAssetId,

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

  /// Read only object to reflect changes that have occurred on the Edge. Similar to Kubernetes status property for custom resources.
  final AssetStatusResponse? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Globally unique, immutable, non-reusable id.
  final String? uuid,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetEndpointProfileRef': ?assetEndpointProfileRef,
      'attributes': ?attributes,
      'azureApiVersion': ?azureApiVersion,
      'datasets': ?switch (datasets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DatasetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultTopic': ?defaultTopic?.toMap(),
      'description': ?description,
      'discoveredAssetRefs': ?discoveredAssetRefs,
      'displayName': ?displayName,
      'documentationUri': ?documentationUri,
      'enabled': ?enabled,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EventResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'externalAssetId': ?externalAssetId,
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
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetEndpointProfileRef: pulumi.decodeOptional(
        map['assetEndpointProfileRef'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptional(map['attributes'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      datasets: pulumi.decodeOptional(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, DatasetResponse.fromMap),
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      discoveredAssetRefs: pulumi.decodeOptional(
        map['discoveredAssetRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentationUri: pulumi.decodeOptional(
        map['documentationUri'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeObjectList(value, EventResponse.fromMap),
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      externalAssetId: pulumi.decodeOptional(
        map['externalAssetId'],
        pulumi.decodeString,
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
      status: pulumi.decodeNullableObject(
        map['status'],
        AssetStatusResponse.fromMap,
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeNumber),
    );
  }
}
