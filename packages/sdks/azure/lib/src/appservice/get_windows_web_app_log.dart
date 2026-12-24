// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_log_application_log.dart';
import 'get_windows_web_app_log_http_log.dart';

class const GetWindowsWebAppLog({
  /// A `applicationLogs` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppLogApplicationLog>>
  applicationLogs,

  /// Is Detailed Error Messaging enabled.
  required final pulumi.Input<bool> detailedErrorMessages,

  /// Is Failed Request Tracing enabled.
  required final pulumi.Input<bool> failedRequestTracing,

  /// An `httpLogs` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppLogHttpLog>> httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppLogApplicationLog>,
            List<Map<String, dynamic>>
          >(
            applicationLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppLogApplicationLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'detailedErrorMessages': detailedErrorMessages,
      'failedRequestTracing': failedRequestTracing,
      'httpLogs':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppLogHttpLog>,
            List<Map<String, dynamic>>
          >(
            httpLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppLogHttpLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLogs: pulumi.decodeInput(
        map['applicationLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppLogApplicationLog.fromMap,
        ),
      ),
      detailedErrorMessages: pulumi.decodeInput(
        map['detailedErrorMessages'],
        pulumi.decodeBool,
      ),
      failedRequestTracing: pulumi.decodeInput(
        map['failedRequestTracing'],
        pulumi.decodeBool,
      ),
      httpLogs: pulumi.decodeInput(
        map['httpLogs'],
        (value) =>
            pulumi.decodeObjectList(value, GetWindowsWebAppLogHttpLog.fromMap),
      ),
    );
  }
}
