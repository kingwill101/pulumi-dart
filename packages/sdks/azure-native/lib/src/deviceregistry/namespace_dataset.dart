import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination.dart';
import 'dataset_mqtt_destination.dart';
import 'dataset_storage_destination.dart';
import 'namespace_dataset_data_point.dart';

/// Defines the dataset properties.
class const NamespaceDataset({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<NamespaceDatasetDataPoint>?>? dataPoints,

  /// Reference to a data source for a given dataset.
  final pulumi.Input<String?>? dataSource,

  /// Stringified JSON that contains connector-specific JSON string that describes configuration for the specific dataset.
  final pulumi.Input<String?>? datasetConfiguration,

  /// Destinations for a dataset.
  final pulumi.Input<List<dynamic>?>? destinations,

  /// Name of the dataset.
  required final pulumi.Input<String> name,

  /// URI or type definition ID.
  final pulumi.Input<String?>? typeRef,
}) {
  /// Typed view of [destinations].
  pulumi.Output<List<NamespaceDatasetDestinationsUnion>?>?
  get destinationsValue =>
      destinations?.toOutput().apply<List<NamespaceDatasetDestinationsUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<NamespaceDatasetDestinationsUnion>>(
              value,
              (items) => pulumi.decodeList<NamespaceDatasetDestinationsUnion>(
                items,
                NamespaceDatasetDestinationsUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDatasetDataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDatasetDataPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSource': ?dataSource,
      'datasetConfiguration': ?datasetConfiguration,
      'destinations': ?destinations,
      'name': name,
      'typeRef': ?typeRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) =>
            pulumi.decodeObjectList(value, NamespaceDatasetDataPoint.fromMap),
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceDatasetDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDatasetDestinationsUnion item => item,
    DatasetBrokerStateStoreDestination item =>
      NamespaceDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
        item,
      ),
    DatasetMqttDestination item =>
      NamespaceDatasetDestinationsUnionAsDatasetMqttDestination(item),
    DatasetStorageDestination item =>
      NamespaceDatasetDestinationsUnionAsDatasetStorageDestination(item),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDatasetDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDatasetDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      NamespaceDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
        DatasetBrokerStateStoreDestination.fromMap(map),
      ),
    'Mqtt' => NamespaceDatasetDestinationsUnionAsDatasetMqttDestination(
      DatasetMqttDestination.fromMap(map),
    ),
    'Storage' => NamespaceDatasetDestinationsUnionAsDatasetStorageDestination(
      DatasetStorageDestination.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown NamespaceDatasetDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDatasetDestinationsUnionAsDatasetBrokerStateStoreDestination(
  final DatasetBrokerStateStoreDestination value,
) extends NamespaceDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const NamespaceDatasetDestinationsUnionAsDatasetMqttDestination(
  final DatasetMqttDestination value,
) extends NamespaceDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDatasetDestinationsUnionAsDatasetStorageDestination(
  final DatasetStorageDestination value,
) extends NamespaceDatasetDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
