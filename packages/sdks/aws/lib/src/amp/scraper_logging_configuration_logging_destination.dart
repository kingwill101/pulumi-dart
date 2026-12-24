// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scraper_logging_configuration_logging_destination_cloudwatch_logs.dart';

class const ScraperLoggingConfigurationLoggingDestination({
  /// Configuration block for CloudWatch Logs destination. See `cloudwatchLogs` Block below.
  required final pulumi.Input<
    ScraperLoggingConfigurationLoggingDestinationCloudwatchLogs
  >
  cloudwatchLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          pulumi.Input.mapInputValue<
            ScraperLoggingConfigurationLoggingDestinationCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeObjectInput(
        map['cloudwatchLogs'],
        ScraperLoggingConfigurationLoggingDestinationCloudwatchLogs.fromMap,
      ),
    );
  }
}
