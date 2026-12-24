// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_logs_application_logs.dart';
import 'linux_web_app_slot_logs_http_logs.dart';

class const LinuxWebAppSlotLogs({
  /// A `applicationLogs` block as defined above.
  final pulumi.Input<LinuxWebAppSlotLogsApplicationLogs?>? applicationLogs,

  /// Should detailed error messages be enabled?
  final pulumi.Input<bool?>? detailedErrorMessages,

  /// Should the failed request tracing be enabled?
  final pulumi.Input<bool?>? failedRequestTracing,

  /// An `httpLogs` block as defined above.
  final pulumi.Input<LinuxWebAppSlotLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessages': ?detailedErrorMessages,
      'failedRequestTracing': ?failedRequestTracing,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        LinuxWebAppSlotLogsApplicationLogs.fromMap,
      ),
      detailedErrorMessages: pulumi.decodeOptionalInput(
        map['detailedErrorMessages'],
        pulumi.decodeBool,
      ),
      failedRequestTracing: pulumi.decodeOptionalInput(
        map['failedRequestTracing'],
        pulumi.decodeBool,
      ),
      httpLogs: pulumi.decodeOptionalObjectInput(
        map['httpLogs'],
        LinuxWebAppSlotLogsHttpLogs.fromMap,
      ),
    );
  }
}
