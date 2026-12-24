// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_logging_configuration_destination_cloudwatch_logs.dart';
import 'query_logging_configuration_destination_filters.dart';

class const QueryLoggingConfigurationDestination({
  /// Configuration block for CloudWatch Logs destination. See `cloudwatchLogs` Block.
  required final pulumi.Input<
    QueryLoggingConfigurationDestinationCloudwatchLogs
  >
  cloudwatchLogs,

  /// List of filter configurations that specify which logs should be sent to the destination. See `filters` Block.
  required final pulumi.Input<QueryLoggingConfigurationDestinationFilters>
  filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          pulumi.Input.mapInputValue<
            QueryLoggingConfigurationDestinationCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'filters':
          pulumi.Input.mapInputValue<
            QueryLoggingConfigurationDestinationFilters,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeObjectInput(
        map['cloudwatchLogs'],
        QueryLoggingConfigurationDestinationCloudwatchLogs.fromMap,
      ),
      filters: pulumi.decodeObjectInput(
        map['filters'],
        QueryLoggingConfigurationDestinationFilters.fromMap,
      ),
    );
  }
}
