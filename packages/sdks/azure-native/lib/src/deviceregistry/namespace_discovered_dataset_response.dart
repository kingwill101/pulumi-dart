import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination_response.dart';
import 'dataset_mqtt_destination_response.dart';
import 'dataset_storage_destination_response.dart';
import 'namespace_discovered_dataset_data_point_response.dart';

/// Defines the dataset properties.
class const NamespaceDiscoveredDatasetResponse({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<NamespaceDiscoveredDatasetDataPointResponse>?>?
  dataPoints,

  /// Reference to a data source for a given dataset.
  final pulumi.Input<String?>? dataSource,

  /// Stringified JSON that contains connector-specific properties that describes configuration for the specific dataset.
  final pulumi.Input<String?>? datasetConfiguration,

  /// Destinations for a dataset.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Timestamp (in UTC) indicating when the dataset was added or modified.
  final pulumi.Input<String?>? lastUpdatedOn,

  /// Name of the dataset.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceDiscoveredDatasetResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredDatasetResponseDestinationsUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<NamespaceDiscoveredDatasetResponseDestinationsUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    NamespaceDiscoveredDatasetResponseDestinationsUnion
                  >(
                    items,
                    NamespaceDiscoveredDatasetResponseDestinationsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredDatasetDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredDatasetDataPointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSource': ?dataSource,
      'datasetConfiguration': ?datasetConfiguration,
      'destinations': ?destinations,
      'lastUpdatedOn': ?lastUpdatedOn,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDiscoveredDatasetDataPointResponse.fromMap,
        ),
      ),
      dataSource: pulumi.decodeOptionalInput(
        map['dataSource'],
        pulumi.decodeString,
      ),
      datasetConfiguration: pulumi.decodeOptionalInput(
        map['datasetConfiguration'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      lastUpdatedOn: pulumi.decodeOptionalInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceDiscoveredDatasetResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredDatasetResponseDestinationsUnion item => item,
    DatasetBrokerStateStoreDestinationResponse item =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        item,
      ),
    DatasetMqttDestinationResponse item =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
        item,
      ),
    DatasetStorageDestinationResponse item =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredDatasetResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredDatasetResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        DatasetBrokerStateStoreDestinationResponse.fromMap(map),
      ),
    'Mqtt' =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
        DatasetMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
        DatasetStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredDatasetResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
  final DatasetBrokerStateStoreDestinationResponse value,
) extends NamespaceDiscoveredDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
  final DatasetMqttDestinationResponse value,
) extends NamespaceDiscoveredDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
  final DatasetStorageDestinationResponse value,
) extends NamespaceDiscoveredDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
