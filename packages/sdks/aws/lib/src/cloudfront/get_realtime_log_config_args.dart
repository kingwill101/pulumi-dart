// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_get_realtime_log_config_get_realtime_log_config_args_doc}
/// Arguments for getRealtimeLogConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_get_realtime_log_config_get_realtime_log_config_args_doc}
class const GetRealtimeLogConfigArgs({
  /// Unique name to identify this real-time log configuration.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
