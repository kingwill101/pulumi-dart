// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_logs_application_logs.dart';
import 'linux_web_app_logs_http_logs.dart';

class const LinuxWebAppLogs({
  /// A `applicationLogs` block as defined above.
  final pulumi.Input<LinuxWebAppLogsApplicationLogs?>? applicationLogs,

  /// Should detailed error messages be enabled?
  final pulumi.Input<bool?>? detailedErrorMessages,

  /// Should the failed request tracing be enabled?
  final pulumi.Input<bool?>? failedRequestTracing,

  /// An `httpLogs` block as defined above.
  final pulumi.Input<LinuxWebAppLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessages': ?detailedErrorMessages,
      'failedRequestTracing': ?failedRequestTracing,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        LinuxWebAppLogsApplicationLogs.fromMap,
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
        LinuxWebAppLogsHttpLogs.fromMap,
      ),
    );
  }
}
