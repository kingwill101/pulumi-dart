// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPreviewsBaseConfigObservabilityLogs({
  /// A list of destinations where logs will be exported to.
  final pulumi.Input<List<String>?>? destinations,

  /// Whether logs are enabled for the Worker.
  final pulumi.Input<bool?>? enabled,

  /// The sampling rate for logs. From 0 to 1 (1 = 100%, 0.1 = 10%).
  final pulumi.Input<double?>? headSamplingRate,

  /// Whether [invocation logs](https://developers.cloudflare.com/workers/observability/logs/workers-logs/#invocation-logs) are enabled for the Worker.
  final pulumi.Input<bool?>? invocationLogs,

  /// Whether log persistence is enabled for the Worker.
  final pulumi.Input<bool?>? persist,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'enabled': ?enabled,
      'headSamplingRate': ?headSamplingRate,
      'invocationLogs': ?invocationLogs,
      'persist': ?persist,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      headSamplingRate: pulumi.decodeOptionalInput(
        map['headSamplingRate'],
        pulumi.decodeNumber,
      ),
      invocationLogs: pulumi.decodeOptionalInput(
        map['invocationLogs'],
        pulumi.decodeBool,
      ),
      persist: pulumi.decodeOptionalInput(map['persist'], pulumi.decodeBool),
    );
  }
}
