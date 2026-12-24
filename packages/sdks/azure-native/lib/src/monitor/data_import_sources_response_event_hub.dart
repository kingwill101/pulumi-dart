// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Event Hub configuration.
class const DataImportSourcesResponseEventHub({
  /// Event Hub consumer group name
  final pulumi.Input<String?>? consumerGroup,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// The stream to collect from EventHub
  final pulumi.Input<String?>? stream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': ?consumerGroup,
      'name': ?name,
      'stream': ?stream,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      stream: pulumi.decodeOptionalInput(map['stream'], pulumi.decodeString),
    );
  }
}
