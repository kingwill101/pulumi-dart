import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_broker_state_store_destination_response.dart';
import 'dataset_mqtt_destination_response.dart';
import 'dataset_storage_destination_response.dart';
import 'namespace_dataset_data_point_response.dart';

/// Defines the dataset properties.
class const NamespaceDatasetResponse({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<NamespaceDatasetDataPointResponse>?>? dataPoints,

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
  pulumi.Output<List<NamespaceDatasetResponseDestinationsUnion>?>?
  get destinationsValue => destinations
      ?.toOutput()
      .apply<List<NamespaceDatasetResponseDestinationsUnion>?>(
        (value) => pulumi
            .decodeOptional<List<NamespaceDatasetResponseDestinationsUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<NamespaceDatasetResponseDestinationsUnion>(
                    items,
                    NamespaceDatasetResponseDestinationsUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespaceDatasetDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  NamespaceDatasetDataPointResponse,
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
        (value) => pulumi.decodeObjectList(
          value,
          NamespaceDatasetDataPointResponse.fromMap,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      typeRef: pulumi.decodeOptionalInput(map['typeRef'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'target' wire property.
sealed class NamespaceDatasetResponseDestinationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NamespaceDatasetResponseDestinationsUnion item => item,
    DatasetBrokerStateStoreDestinationResponse item =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        item,
      ),
    DatasetMqttDestinationResponse item =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
        item,
      ),
    DatasetStorageDestinationResponse item =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NamespaceDatasetResponseDestinationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid NamespaceDatasetResponseDestinationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['target']) {
    'BrokerStateStore' =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
        DatasetBrokerStateStoreDestinationResponse.fromMap(map),
      ),
    'Mqtt' =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
        DatasetMqttDestinationResponse.fromMap(map),
      ),
    'Storage' =>
      NamespaceDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
        DatasetStorageDestinationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NamespaceDatasetResponseDestinationsUnion discriminator',
    ),
  };
}

final class const NamespaceDatasetResponseDestinationsUnionAsDatasetBrokerStateStoreDestinationResponse(
  final DatasetBrokerStateStoreDestinationResponse value,
) extends NamespaceDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'target': 'BrokerStateStore',
    ...value.toMap(),
  };
}

final class const NamespaceDatasetResponseDestinationsUnionAsDatasetMqttDestinationResponse(
  final DatasetMqttDestinationResponse value,
) extends NamespaceDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Mqtt', ...value.toMap()};
}

final class const NamespaceDatasetResponseDestinationsUnionAsDatasetStorageDestinationResponse(
  final DatasetStorageDestinationResponse value,
) extends NamespaceDatasetResponseDestinationsUnion {
  @override
  Map<String, dynamic> toMap() => {'target': 'Storage', ...value.toMap()};
}
