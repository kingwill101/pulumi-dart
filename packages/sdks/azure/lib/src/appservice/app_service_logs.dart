// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_logs_application_logs.dart';
import 'app_service_logs_http_logs.dart';

class const AppServiceLogs({
  /// An `applicationLogs` block as defined below.
  final pulumi.Input<AppServiceLogsApplicationLogs?>? applicationLogs,

  /// Should `Detailed error messages` be enabled on this App Service? Defaults to `false`.
  final pulumi.Input<bool?>? detailedErrorMessagesEnabled,

  /// Should `Failed request tracing` be enabled on this App Service? Defaults to `false`.
  final pulumi.Input<bool?>? failedRequestTracingEnabled,

  /// An `httpLogs` block as defined below.
  final pulumi.Input<AppServiceLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessagesEnabled': ?detailedErrorMessagesEnabled,
      'failedRequestTracingEnabled': ?failedRequestTracingEnabled,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        AppServiceLogsApplicationLogs.fromMap,
      ),
      detailedErrorMessagesEnabled: pulumi.decodeOptionalInput(
        map['detailedErrorMessagesEnabled'],
        pulumi.decodeBool,
      ),
      failedRequestTracingEnabled: pulumi.decodeOptionalInput(
        map['failedRequestTracingEnabled'],
        pulumi.decodeBool,
      ),
      httpLogs: pulumi.decodeOptionalObjectInput(
        map['httpLogs'],
        AppServiceLogsHttpLogs.fromMap,
      ),
    );
  }
}
