// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDataSourcesDataImportEventHubDataSource({
  /// The Event Hub consumer group name.
  final pulumi.Input<String?>? consumerGroup,

  /// The name which should be used for this data source. This name should be unique across all data sources regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// The stream to collect from Event Hub. Possible value should be a custom stream name.
  required final pulumi.Input<String> stream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerGroup': ?consumerGroup,
      'name': name,
      'stream': stream,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      stream: pulumi.decodeInput(map['stream'], pulumi.decodeString),
    );
  }
}
