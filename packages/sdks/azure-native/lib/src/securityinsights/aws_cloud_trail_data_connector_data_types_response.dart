// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cloud_trail_data_connector_data_types_response_logs.dart';

/// The available data types for Amazon Web Services CloudTrail data connector.
class const AwsCloudTrailDataConnectorDataTypesResponse({
  /// Logs data type.
  required final pulumi.Input<AwsCloudTrailDataConnectorDataTypesResponseLogs>
  logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs':
          pulumi.Input.mapInputValue<
            AwsCloudTrailDataConnectorDataTypesResponseLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeObjectInput(
        map['logs'],
        AwsCloudTrailDataConnectorDataTypesResponseLogs.fromMap,
      ),
    );
  }
}
