// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_logging_options_logging_options_args_doc}
/// The set of arguments for LoggingOptions.
/// {@endtemplate}
/// {@macro pulumi_iot_logging_options_logging_options_args_doc}
class const LoggingOptionsArgs({
  /// The default logging level. Valid Values: `"DEBUG"`, `"INFO"`, `"ERROR"`, `"WARN"`, `"DISABLED"`.
  required final pulumi.Input<String> defaultLogLevel,

  /// If `true` all logs are disabled. The default is `false`.
  final pulumi.Input<bool?>? disableAllLogs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the role that allows IoT to write to CloudWatch logs.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLogLevel': defaultLogLevel,
      'disableAllLogs': ?disableAllLogs,
      'region': ?region,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLogLevel: pulumi.decodeInput(
        map['defaultLogLevel'],
        pulumi.decodeString,
      ),
      disableAllLogs: pulumi.decodeOptionalInput(
        map['disableAllLogs'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
