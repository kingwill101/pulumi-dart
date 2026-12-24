// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_logging_cloudwatch.dart';

class const MicrovmLogging({
  /// Send logs to Amazon CloudWatch Logs. See below.
  final pulumi.Input<MicrovmLoggingCloudwatch?>? cloudwatch,

  /// Disable logging for the MicroVM. Specify an empty block: `disabled {}`.
  final pulumi.Input<Map<String, dynamic>?>? disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatch':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmLoggingCloudwatch,
            Map<String, dynamic>
          >(cloudwatch, (value) => value.toMap()),
      'disabled': ?disabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatch: pulumi.decodeOptionalObjectInput(
        map['cloudwatch'],
        MicrovmLoggingCloudwatch.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(
        map['disabled'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
