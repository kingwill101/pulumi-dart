import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination_response.dart';
import 'dataset_mqtt_destination_response.dart';
import 'dataset_storage_destination_response.dart';
import 'device_ref_response.dart';
import 'event_mqtt_destination_response.dart';
import 'event_storage_destination_response.dart';
import 'extended_location_response.dart';
import 'management_group_response.dart';
import 'namespace_asset_status_response.dart';
import 'namespace_dataset_response.dart';
import 'namespace_event_response.dart';
import 'namespace_stream_response.dart';
import 'stream_mqtt_destination_response.dart';
import 'stream_storage_destination_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceAsset.
class const GetNamespaceAssetResult({
  /// URIs or type definition IDs.
  final List<String>? assetTypeRefs,

  /// A set of key-value pairs that contain custom attributes set by the customer.
  final dynamic attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Array of datasets that are part of the asset. Each dataset describes the data points that make up the set.
  final List<NamespaceDatasetResponse>? datasets,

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

  /// Human-readable description of the asset.
  final String? description,

  /// Reference to the device that provides data for this asset. Must provide device name & endpoint on the device to use.
  final DeviceRefResponse? deviceRef,

  /// Reference to a list of discovered assets. Populated only if the asset has been created from discovery flow. Discovered asset names must be provided.
  final List<String>? discoveredAssetRefs,

  /// Human-readable display name.
  final String? displayName,

  /// Asset documentation reference.
  final String? documentationUri,

  /// Enabled/disabled status of the asset.
  final bool? enabled,

  /// Array of events that are part of the asset. Each event can have per-event configuration.
  final List<NamespaceEventResponse>? events,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Asset ID provided by the customer.
  final String? externalAssetId,

  /// Asset hardware revision number.
  final String? hardwareRevision,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// A timestamp (in UTC) that is updated each time the resource is modified.
  final String? lastTransitionTime,

  /// The geo-location where the resource lives
  final String? location,

  /// Array of management groups that are part of the asset. Each management group can have a per-group configuration.
  final List<ManagementGroupResponse>? managementGroups,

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

  /// Read only object to reflect changes that have occurred on the Edge. Similar to Kubernetes status property for custom resources.
  final NamespaceAssetStatusResponse? status,

  /// Array of streams that are part of the asset. Each stream can have a per-stream configuration.
  final List<NamespaceStreamResponse>? streams,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Globally unique, immutable, non-reusable ID.
  final String? uuid,

  /// An integer that is incremented each time the resource is modified.
  final double? version,
}) {
  /// Typed view of [defaultDatasetsDestinations].
  List<GetNamespaceAssetResultDefaultDatasetsDestinationsUnion>?
  get defaultDatasetsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceAssetResultDefaultDatasetsDestinationsUnion>
      >(
        defaultDatasetsDestinations,
        (items) =>
            pulumi.decodeList<
              GetNamespaceAssetResultDefaultDatasetsDestinationsUnion
            >(
              items,
              GetNamespaceAssetResultDefaultDatasetsDestinationsUnion.fromValue,
            ),
      );

  /// Typed view of [defaultEventsDestinations].
  List<GetNamespaceAssetResultDefaultEventsDestinationsUnion>?
  get defaultEventsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceAssetResultDefaultEventsDestinationsUnion>
      >(
        defaultEventsDestinations,
        (items) => pulumi
            .decodeList<GetNamespaceAssetResultDefaultEventsDestinationsUnion>(
              items,
              GetNamespaceAssetResultDefaultEventsDestinationsUnion.fromValue,
            ),
      );

  /// Typed view of [defaultStreamsDestinations].
  List<GetNamespaceAssetResultDefaultStreamsDestinationsUnion>?
  get defaultStreamsDestinationsValue =>
      pulumi.decodeOptional<
        List<GetNamespaceAssetResultDefaultStreamsDestinationsUnion>
      >(
        defaultStreamsDestinations,
        (items) => pulumi
            .decodeList<GetNamespaceAssetResultDefaultStreamsDestinationsUnion>(
              items,
              GetNamespaceAssetResultDefaultStreamsDestinationsUnion.fromValue,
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
            NamespaceDatasetResponse,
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
      'description': ?description,
      'deviceRef': ?deviceRef?.toMap(),
      'discoveredAssetRefs': ?discoveredAssetRefs,
      'displayName': ?displayName,
      'documentationUri': ?documentationUri,
      'enabled': ?enabled,
      'events': ?switch (events) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NamespaceEventResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'extendedLocation': ?extendedLocation?.toMap(),
      'externalAssetId': ?externalAssetId,
      'hardwareRevision': ?hardwareRevision,
      'id': ?id,
      'lastTransitionTime': ?lastTransitionTime,
      'location': ?location,
      'managementGroups': ?switch (managementGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagementGroupResponse,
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
      'status': ?status?.toMap(),
      'streams': ?switch (streams) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NamespaceStreamResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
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
        (value) =>
            pulumi.decodeObjectList(value, NamespaceDatasetResponse.fromMap),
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
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      deviceRef: pulumi.decodeNullableObject(
        map['deviceRef'],
        DeviceRefResponse.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, NamespaceEventResponse.fromMap),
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
      lastTransitionTime: pulumi.decodeOptional(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managementGroups: pulumi.decodeOptional(
        map['managementGroups'],
        (value) =>
            pulumi.decodeObjectList(value, ManagementGroupResponse.fromMap),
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
      status: pulumi.decodeNullableObject(
        map['status'],
        NamespaceAssetStatusResponse.fromMap,
      ),
      streams: pulumi.decodeOptional(
        map['streams'],
        (value) =>
            pulumi.decodeObjectList(value, NamespaceStreamResponse.fromMap),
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

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceAssetResultDefaultDatasetsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceAssetResultDefaultDatasetsDestinationsUnion item => item,
    DatasetBrokerStateStoreDestinationResponse item =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        item,
      ),
    DatasetMqttDestinationResponse item =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
        item,
      ),
    DatasetStorageDestinationResponse item =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceAssetResultDefaultDatasetsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        DatasetBrokerStateStoreDestinationResponse.fromMap(map),
      ),
    'Mqtt' =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
        DatasetMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
        DatasetStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceAssetResultDefaultDatasetsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
  final DatasetBrokerStateStoreDestinationResponse value,
) extends GetNamespaceAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetMqttDestinationResponse(
  final DatasetMqttDestinationResponse value,
) extends GetNamespaceAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceAssetResultDefaultDatasetsDestinationsUnionAsDatasetStorageDestinationResponse(
  final DatasetStorageDestinationResponse value,
) extends GetNamespaceAssetResultDefaultDatasetsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceAssetResultDefaultEventsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceAssetResultDefaultEventsDestinationsUnion item => item,
    EventMqttDestinationResponse item =>
      GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
        item,
      ),
    EventStorageDestinationResponse item =>
      GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceAssetResultDefaultEventsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceAssetResultDefaultEventsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
        EventMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
        EventStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceAssetResultDefaultEventsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventMqttDestinationResponse(
  final EventMqttDestinationResponse value,
) extends GetNamespaceAssetResultDefaultEventsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceAssetResultDefaultEventsDestinationsUnionAsEventStorageDestinationResponse(
  final EventStorageDestinationResponse value,
) extends GetNamespaceAssetResultDefaultEventsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}

/// Typed variants selected by the 'target' wire property.
sealed class GetNamespaceAssetResultDefaultStreamsDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNamespaceAssetResultDefaultStreamsDestinationsUnion item => item,
    StreamMqttDestinationResponse item =>
      GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
        item,
      ),
    StreamStorageDestinationResponse item =>
      GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNamespaceAssetResultDefaultStreamsDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNamespaceAssetResultDefaultStreamsDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'Mqtt' =>
      GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
        StreamMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
        StreamStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNamespaceAssetResultDefaultStreamsDestinationsUnion discriminator',
    ),
  };
}

final class const GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamMqttDestinationResponse(
  final StreamMqttDestinationResponse value,
) extends GetNamespaceAssetResultDefaultStreamsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const GetNamespaceAssetResultDefaultStreamsDestinationsUnionAsStreamStorageDestinationResponse(
  final StreamStorageDestinationResponse value,
) extends GetNamespaceAssetResultDefaultStreamsDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
