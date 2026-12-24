// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultObservabilityLogs({
  /// A list of destinations where logs will be exported to.
  required final pulumi.Input<List<String>> destinations,

  /// Whether logs are enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%). Default is 1.
  required final pulumi.Input<double> headSamplingRate,

  /// Whether [invocation logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs) are enabled for the Worker.
  required final pulumi.Input<bool> invocationLogs,

  /// Whether log persistence is enabled for the Worker.
  required final pulumi.Input<bool> persist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'enabled': enabled,
      'headSamplingRate': headSamplingRate,
      'invocationLogs': invocationLogs,
      'persist': persist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      invocationLogs: pulumi.decodeInput(
        map['invocationLogs'],
        pulumi.decodeBool,
      ),
      persist: pulumi.decodeInput(map['persist'], pulumi.decodeBool),
    );
  }
}
