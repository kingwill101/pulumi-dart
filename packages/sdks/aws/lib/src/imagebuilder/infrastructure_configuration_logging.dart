// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'infrastructure_configuration_logging_s3_logs.dart';

class const InfrastructureConfigurationLogging({
  /// Configuration block with S3 logging settings. Detailed below.
  required final pulumi.Input<InfrastructureConfigurationLoggingS3Logs> s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Logs':
          pulumi.Input.mapInputValue<
            InfrastructureConfigurationLoggingS3Logs,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Logs: pulumi.decodeObjectInput(
        map['s3Logs'],
        InfrastructureConfigurationLoggingS3Logs.fromMap,
      ),
    );
  }
}
