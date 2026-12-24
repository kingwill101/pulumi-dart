// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of a specific logging destination (the producer project or the consumer project).
class const LoggingDestinationResponse({
  /// Names of the logs to be sent to this destination. Each name must be defined in the Service.logs section. If the log name is not a domain scoped name, it will be automatically prefixed with the service name followed by "/".
  required final pulumi.Input<List<String>> logs,

  /// The monitored resource type. The type must be defined in the Service.monitored_resources section.
  required final pulumi.Input<String> monitoredResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': logs,
      'monitoredResource': monitoredResource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeInput(
        map['logs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      monitoredResource: pulumi.decodeInput(
        map['monitoredResource'],
        pulumi.decodeString,
      ),
    );
  }
}
