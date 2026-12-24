// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MediaInsightsPipelineConfigurationElementKinesisDataStreamSinkConfiguration({
  /// Kinesis Data Stream to deliver results.
  required final pulumi.Input<String> insightsTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'insightsTarget': insightsTarget};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightsTarget: pulumi.decodeInput(
        map['insightsTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
