// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_log_publishing_options_cloudwatch_log_destination.dart';

class const PipelineLogPublishingOptions({
  /// Destination for OpenSearch Ingestion logs sent to Amazon CloudWatch Logs. This parameter is required if IsLoggingEnabled is set to true. See `cloudwatchLogDestination` below.
  final pulumi.Input<PipelineLogPublishingOptionsCloudwatchLogDestination?>?
  cloudwatchLogDestination,

  /// Whether logs should be published.
  final pulumi.Input<bool?>? isLoggingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineLogPublishingOptionsCloudwatchLogDestination,
            Map<String, dynamic>
          >(cloudwatchLogDestination, (value) => value.toMap()),
      'isLoggingEnabled': ?isLoggingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogDestination: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogDestination'],
        PipelineLogPublishingOptionsCloudwatchLogDestination.fromMap,
      ),
      isLoggingEnabled: pulumi.decodeOptionalInput(
        map['isLoggingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
