// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
