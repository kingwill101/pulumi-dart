// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDataFlow({
  /// The built-in transform to transform stream data.
  final pulumi.Input<String?>? builtInTransform,

  /// Specifies a list of destination names. A `azureMonitorMetrics` data source only allows for stream of kind `Microsoft-InsightsMetrics`.
  required final pulumi.Input<List<String>> destinations,

  /// The output stream of the transform. Only required if the data flow changes data to a different stream.
  final pulumi.Input<String?>? outputStream,

  /// Specifies a list of streams. Possible values include but not limited to `Microsoft-Event`, `Microsoft-InsightsMetrics`, `Microsoft-Perf`, `Microsoft-Syslog`, `Microsoft-WindowsEvent`, and `Microsoft-PrometheusMetrics`.
  required final pulumi.Input<List<String>> streams,

  /// The KQL query to transform stream data.
  final pulumi.Input<String?>? transformKql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInTransform': ?builtInTransform,
      'destinations': destinations,
      'outputStream': ?outputStream,
      'streams': streams,
      'transformKql': ?transformKql,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInTransform: pulumi.decodeOptionalInput(
        map['builtInTransform'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputStream: pulumi.decodeOptionalInput(
        map['outputStream'],
        pulumi.decodeString,
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformKql: pulumi.decodeOptionalInput(
        map['transformKql'],
        pulumi.decodeString,
      ),
    );
  }
}
