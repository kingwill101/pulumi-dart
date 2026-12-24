// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_infrastructure_configuration_logging_s3_log.dart';

class const GetInfrastructureConfigurationLogging({
  /// Nested list of S3 logs settings.
  required final pulumi.Input<List<GetInfrastructureConfigurationLoggingS3Log>>
  s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Logs':
          pulumi.Input.mapInputValue<
            List<GetInfrastructureConfigurationLoggingS3Log>,
            List<Map<String, dynamic>>
          >(
            s3Logs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInfrastructureConfigurationLoggingS3Log,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Logs: pulumi.decodeInput(
        map['s3Logs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInfrastructureConfigurationLoggingS3Log.fromMap,
        ),
      ),
    );
  }
}
