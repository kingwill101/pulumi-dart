// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slot_logs_application_logs.dart';
import 'slot_logs_http_logs.dart';

class const SlotLogs({
  /// An `applicationLogs` block as defined below.
  final pulumi.Input<SlotLogsApplicationLogs?>? applicationLogs,

  /// Should `Detailed error messages` be enabled on this App Service slot? Defaults to `false`.
  final pulumi.Input<bool?>? detailedErrorMessagesEnabled,

  /// Should `Failed request tracing` be enabled on this App Service slot? Defaults to `false`.
  final pulumi.Input<bool?>? failedRequestTracingEnabled,

  /// An `httpLogs` block as defined below.
  final pulumi.Input<SlotLogsHttpLogs?>? httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          ?pulumi.Input.mapOptionalInputValue<
            SlotLogsApplicationLogs,
            Map<String, dynamic>
          >(applicationLogs, (value) => value.toMap()),
      'detailedErrorMessagesEnabled': ?detailedErrorMessagesEnabled,
      'failedRequestTracingEnabled': ?failedRequestTracingEnabled,
      'httpLogs':
          ?pulumi.Input.mapOptionalInputValue<
            SlotLogsHttpLogs,
            Map<String, dynamic>
          >(httpLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeOptionalObjectInput(
        map['applicationLogs'],
        SlotLogsApplicationLogs.fromMap,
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
        SlotLogsHttpLogs.fromMap,
      ),
    );
  }
}
