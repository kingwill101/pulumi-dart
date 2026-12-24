// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration of the destination of the data.
class const DCRConfigurationResponse({
  /// Represents the data collection ingestion endpoint in log analytics.
  required final pulumi.Input<String> dataCollectionEndpoint,

  /// The data collection rule immutable id, the rule defines the transformation and data destination.
  required final pulumi.Input<String> dataCollectionRuleImmutableId,

  /// The stream we are sending the data to.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpoint': dataCollectionEndpoint,
      'dataCollectionRuleImmutableId': dataCollectionRuleImmutableId,
      'streamName': streamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpoint: pulumi.decodeInput(
        map['dataCollectionEndpoint'],
        pulumi.decodeString,
      ),
      dataCollectionRuleImmutableId: pulumi.decodeInput(
        map['dataCollectionRuleImmutableId'],
        pulumi.decodeString,
      ),
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
