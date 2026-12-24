// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogMetricFilterMetricTransformation({
  /// The value to emit when a filter pattern does not match a log event. Conflicts with `dimensions`.
  final pulumi.Input<String?>? defaultValue,

  /// Map of fields to use as dimensions for the metric. Up to 3 dimensions are allowed. Conflicts with `defaultValue`.
  final pulumi.Input<Map<String, String>?>? dimensions,

  /// The name of the CloudWatch metric to which the monitored log information should be published (e.g., `ErrorCount`)
  required final pulumi.Input<String> name,

  /// The destination namespace of the CloudWatch metric.
  required final pulumi.Input<String> namespace,

  /// The unit to assign to the metric. If you omit this, the unit is set as `None`.
  final pulumi.Input<String?>? unit,

  /// What to publish to the metric. For example, if you're counting the occurrences of a particular term like "Error", the value will be "1" for each occurrence. If you're counting the bytes transferred the published value will be the value in the log event.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'dimensions': ?dimensions,
      'name': name,
      'namespace': namespace,
      'unit': ?unit,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
