import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination.dart';
import 'dataset_mqtt_destination.dart';
import 'dataset_storage_destination.dart';
import 'namespace_discovered_dataset_data_point.dart';

/// Defines the dataset properties.
class const NamespaceDiscoveredDataset({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<NamespaceDiscoveredDatasetDataPoint>?>? dataPoints,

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
  pulumi.Output<List<NamespaceDiscoveredDatasetDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDiscoveredDatasetDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceDiscoveredDatasetDestinationsUnion>>(
              value,
              (items) => pulumi
                  .decodeList<NamespaceDiscoveredDatasetDestinationsUnion>(
                    items,
                    NamespaceDiscoveredDatasetDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDiscoveredDatasetDataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDiscoveredDatasetDataPoint,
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
          NamespaceDiscoveredDatasetDataPoint.fromMap,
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
sealed class NamespaceDiscoveredDatasetDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDiscoveredDatasetDestinationsUnion item => item,
    DatasetBrokerStateStoreDestination item =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
        item,
      ),
    DatasetMqttDestination item =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetMqttDestination(item),
    DatasetStorageDestination item =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetStorageDestination(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDiscoveredDatasetDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDiscoveredDatasetDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
        DatasetBrokerStateStoreDestination.fromMap(map),
      ),
    'Mqtt' =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetMqttDestination(
        DatasetMqttDestination.fromMap(map),
      ),
    'Storage' =>
      NamespaceDiscoveredDatasetDestinationsUnionAsDatasetStorageDestination(
        DatasetStorageDestination.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDiscoveredDatasetDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDiscoveredDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
  final DatasetBrokerStateStoreDestination value,
) extends NamespaceDiscoveredDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const NamespaceDiscoveredDatasetDestinationsUnionAsDatasetMqttDestination(
  final DatasetMqttDestination value,
) extends NamespaceDiscoveredDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDiscoveredDatasetDestinationsUnionAsDatasetStorageDestination(
  final DatasetStorageDestination value,
) extends NamespaceDiscoveredDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
