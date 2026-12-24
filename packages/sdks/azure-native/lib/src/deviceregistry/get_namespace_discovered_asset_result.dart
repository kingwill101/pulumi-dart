import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination_response.dart';
import 'dataset_mqtt_destination_response.dart';
import 'dataset_storage_destination_response.dart';
import 'device_ref_response.dart';
import 'event_mqtt_destination_response.dart';
import 'event_storage_destination_response.dart';
import 'extended_location_response.dart';
import 'namespace_discovered_dataset_response.dart';
import 'namespace_discovered_event_response.dart';
import 'namespace_discovered_management_group_response.dart';
import 'namespace_discovered_stream_response.dart';
import 'stream_mqtt_destination_response.dart';
import 'stream_storage_destination_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceDiscoveredAsset.
class const GetNamespaceDiscoveredAssetResult({
  /// URIs or type definition IDs.
  final List<String>? assetTypeRefs,

  /// A set of key-value pairs that contain custom attributes.
  final dynamic attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of datasets that are part of the asset. Each dataset spec describes the data points that make up the set.
  final List<NamespaceDiscoveredDatasetResponse>? datasets,

  /// Stringified JSON that contains connector-specific default configuration for all datasets. Each dataset can have its own configuration that overrides the default settings here.
  final String? defaultDatasetsConfiguration,

  /// Default destinations for a dataset.
  final List<dynamic>? defaultDatasetsDestinations,

  /// Stringified JSON that contains connector-specific default configuration for all events. Each event can have its own configuration that overrides the default settings here.
  final String? defaultEventsConfiguration,

  /// Default destinations for an event.
  final List<dynamic>? defaultEventsDestinations,

  /// Stringified JSON that contains connector-specific default configuration for all management groups. Each management group can have its own configuration that overrides the default settings here.
  final String? defaultManagementGroupsConfiguration,

  /// Stringified JSON that contains connector-specific default configuration for all streams. Each stream can have its own configuration that overrides the default settings here.
  final String? defaultStreamsConfiguration,

  /// Default destinations for a stream.
  final List<dynamic>? defaultStreamsDestinations,

  /// Reference to the device that provides data for this asset. Must provide device name & endpoint on the device to use.
  final DeviceRefResponse? deviceRef,

  /// Identifier used to detect changes in the asset.
  final String? discoveryId,

  /// Asset documentation reference.
  final String? documentationUri,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final List<NamespaceDiscoveredEventResponse>? events,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Asset hardware revision number.
  final String? hardwareRevision,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Array of management groups that are part of the asset. Each management group can have a per-group configuration.
  final List<NamespaceDiscoveredManagementGroupResponse>? managementGroups,

  /// Asset manufacturer.
  final String? manufacturer,

  /// Asset manufacturer URI.
  final String? manufacturerUri,

  /// Asset model.
  final String? model,

  /// The name of the resource
  final String? name,

  /// Asset product code.
  final String? productCode,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Asset serial number.
  final String? serialNumber,

  /// Asset software revision number.
  final String? softwareRevision,

  /// Array of streams that are part of the asset. Each stream can have a per-stream configuration.
  final List<NamespaceDiscoveredStreamResponse>? streams,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  /// Typed view of [defaultDatasetsDestinations].
  List<GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion>?
  get defaultDatasetsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion>
      >(
        defaultDatasetsDestinations,
        (items) =>
            pulumi.decodeList<
              GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion
            >(
              items,
              GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [defaultEventsDestinations].
  List<GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion>?
  get defaultEventsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion>
      >(
        defaultEventsDestinations,
        (items) =>
            pulumi.decodeList<
              GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion
            >(
              items,
              GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [defaultStreamsDestinations].
  List<GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion>?
  get defaultStreamsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion>
      >(
        defaultStreamsDestinations,
        (items) =>
            pulumi.decodeList<
              GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion
            >(
              items,
              GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetTypeRefs': ?assetTypeRefs,
      'attributes': ?attributes,
      'azureApiVersion': ?azureApiVersion,
      'datasets': ?switch (datasets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceDiscoveredDatasetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultDatasetsConfiguration': ?defaultDatasetsConfiguration,
      'defaultDatasetsDestinations': ?defaultDatasetsDestinations,
      'defaultEventsConfiguration': ?defaultEventsConfiguration,
      'defaultEventsDestinations': ?defaultEventsDestinations,
      'defaultManagementGroupsConfiguration':
          ?defaultManagementGroupsConfiguration,
      'defaultStreamsConfiguration': ?defaultStreamsConfiguration,
      'defaultStreamsDestinations': ?defaultStreamsDestinations,
      'deviceRef': ?deviceRef?.toMap(),
      'discoveryId': ?discoveryId,
      'documentationUri': ?documentationUri,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceDiscoveredEventResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'hardwareRevision': ?hardwareRevision,
      'id': ?id,
      'location': ?location,
      'managementGroups': ?switch (managementGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceDiscoveredManagementGroupResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'manufacturer': ?manufacturer,
      'manufacturerUri': ?manufacturerUri,
      'model': ?model,
      'name': ?name,
      'productCode': ?productCode,
      'provisioningState': ?provisioningState,
      'serialNumber': ?serialNumber,
      'softwareRevision': ?softwareRevision,
      'streams': ?switch (streams) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceDiscoveredStreamResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetTypeRefs: pulumi.decodeOptional(
        map['assetTypeRefs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributes: pulumi.decodeOptional(map['attributes'], (value) => value),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      datasets: pulumi.decodeOptional(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredDatasetResponse.fromMap,
        ),
      ),
      defaultDatasetsConfiguration: pulumi.decodeOptional(
        map['defaultDatasetsConfiguration'],
        pulumi.decodeString,
      ),
      defaultDatasetsDestinations: pulumi.decodeOptional(
        map['defaultDatasetsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultEventsConfiguration: pulumi.decodeOptional(
        map['defaultEventsConfiguration'],
        pulumi.decodeString,
      ),
      defaultEventsDestinations: pulumi.decodeOptional(
        map['defaultEventsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      defaultManagementGroupsConfiguration: pulumi.decodeOptional(
        map['defaultManagementGroupsConfiguration'],
        pulumi.decodeString,
      ),
      defaultStreamsConfiguration: pulumi.decodeOptional(
        map['defaultStreamsConfiguration'],
        pulumi.decodeString,
      ),
      defaultStreamsDestinations: pulumi.decodeOptional(
        map['defaultStreamsDestinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      deviceRef: pulumi.decodeNullableObject(
        map['deviceRef'],
        DeviceRefResponse.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredEventResponse.fromMap,
        ),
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
      managementGroups: pulumi.decodeOptional(
        map['managementGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredManagementGroupResponse.fromMap,
        ),
      ),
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
      streams: pulumi.decodeOptional(
        map['streams'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredStreamResponse.fromMap,
        ),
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

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion item =>
      item,
    DatasetBrokerStateStoreDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        item,
      ),
    DatasetMqttDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
        item,
      ),
    DatasetStorageDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        DatasetBrokerStateStoreDestinationResponse.fromMap(map),
      ),
    'Mqtt' =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
        DatasetMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
        DatasetStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
  final DatasetBrokerStateStoreDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
  final DatasetMqttDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
  final DatasetStorageDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion item =>
      item,
    EventMqttDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
        item,
      ),
    EventStorageDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
        EventMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
        EventStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
  final EventMqttDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
  final EventStorageDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultEventsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion item =>
      item,
    StreamMqttDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
        item,
      ),
    StreamStorageDestinationResponse item =>
      GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
        StreamMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
        StreamStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
  final StreamMqttDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
  final StreamStorageDestinationResponse value,
) extends GetNamespaceDiscoveredAssetResultDefaultStreamsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
