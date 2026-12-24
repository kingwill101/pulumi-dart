// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_point.dart';
import 'topic.dart';

/// Defines the dataset properties.
class const Dataset({
  /// Array of data points that are part of the dataset. Each data point can have per-data point configuration.
  final pulumi.Input<List<DataPoint>?>? dataPoints,

  /// Stringified JSON that contains connector-specific JSON string that describes configuration for the specific dataset.
  final pulumi.Input<String?>? datasetConfiguration,

  /// Name of the dataset.
  required final pulumi.Input<String> name,

  /// Object that describes the topic information for the specific dataset.
  final pulumi.Input<Topic?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataPoint>,
            List<Map<String, dynamic>>
          >(
            dataPoints,
            (value) => pulumi.Input.encodeList<DataPoint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'datasetConfiguration': ?datasetConfiguration,
      'name': name,
      'topic': ?pulumi.Input.mapOptionalInputValue<Topic, Map<String, dynamic>>(
        topic,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPoints: pulumi.decodeOptionalInput(
        map['dataPoints'],
        (value) => pulumi.decodeObjectList(value, DataPoint.fromMap),
      ),
      datasetConfiguration: pulumi.decodeOptionalInput(
        map['datasetConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      topic: pulumi.decodeOptionalObjectInput(map['topic'], Topic.fromMap),
    );
  }
}
