// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_log_application_log.dart';
import 'get_linux_web_app_log_http_log.dart';

class const GetLinuxWebAppLog({
  /// A `applicationLogs` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppLogApplicationLog>>
  applicationLogs,

  /// Is Detailed Error Messaging enabled.
  required final pulumi.Input<bool> detailedErrorMessages,

  /// Is Failed Request Tracing enabled.
  required final pulumi.Input<bool> failedRequestTracing,

  /// An `httpLogs` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppLogHttpLog>> httpLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLogs':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppLogApplicationLog>,
            List<Map<String, dynamic>>
          >(
            applicationLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppLogApplicationLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'detailedErrorMessages': detailedErrorMessages,
      'failedRequestTracing': failedRequestTracing,
      'httpLogs':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppLogHttpLog>,
            List<Map<String, dynamic>>
          >(
            httpLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppLogHttpLog,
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
          GetLinuxWebAppLogApplicationLog.fromMap,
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
            pulumi.decodeObjectList(value, GetLinuxWebAppLogHttpLog.fromMap),
      ),
    );
  }
}
