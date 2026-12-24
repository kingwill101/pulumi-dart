// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'discovered_data_point_response.dart';
import 'topic_response.dart';

/// Defines the dataset properties.
class const DiscoveredDatasetResponse({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<DiscoveredDataPointResponse>?>? dataPoints,

  /// Stringified JSON that contains connector-specific properties that describes configuration for the specific dataset.
  final pulumi.Input<String?>? datasetConfiguration,

  /// Name of the dataset.
  required final pulumi.Input<String> name,

  /// Object that describes the topic information for the specific dataset.
  final pulumi.Input<TopicResponse?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<DiscoveredDataPointResponse>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) =>
                pulumi.Input.encodeList<
                  DiscoveredDataPointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datasetConfiguration': ?datasetConfiguration,
      'name': name,
      'topic':
          ?pulumi.Input.mapOptionalInputValue<
            TopicResponse,
            Map<String, dynamic>
          >(topic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) =>
            pulumi.decodeObjectList(value, DiscoveredDataPointResponse.fromMap),
      ),
      datasetConfiguration: pulumi.decodeOptionalInput(
        map['datasetConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      topic: pulumi.decodeOptionalObjectInput(
        map['topic'],
        TopicResponse.fromMap,
      ),
    );
  }
}
