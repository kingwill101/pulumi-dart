// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'session_logger_log_configuration_s3.dart';

class const SessionLoggerLogConfiguration({
  /// Configuration block for S3 log delivery. See `s3` Block below.
  final pulumi.Input<SessionLoggerLogConfigurationS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            SessionLoggerLogConfigurationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        SessionLoggerLogConfigurationS3.fromMap,
      ),
    );
  }
}
