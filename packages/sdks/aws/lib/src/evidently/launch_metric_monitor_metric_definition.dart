// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchMetricMonitorMetricDefinition({
  /// Specifies the entity, such as a user or session, that does an action that causes a metric value to be recorded. An example is `userDetails.userID`.
  required final pulumi.Input<String> entityIdKey,

  /// Specifies The EventBridge event pattern that defines how the metric is recorded.
  final pulumi.Input<String?>? eventPattern,

  /// Specifies the name for the metric.
  required final pulumi.Input<String> name,

  /// Specifies a label for the units that the metric is measuring.
  final pulumi.Input<String?>? unitLabel,

  /// Specifies the value that is tracked to produce the metric.
  required final pulumi.Input<String> valueKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityIdKey': entityIdKey,
      'eventPattern': ?eventPattern,
      'name': name,
      'unitLabel': ?unitLabel,
      'valueKey': valueKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityIdKey: pulumi.decodeInput(map['entityIdKey'], pulumi.decodeString),
      eventPattern: pulumi.decodeOptionalInput(
        map['eventPattern'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      unitLabel: pulumi.decodeOptionalInput(
        map['unitLabel'],
        pulumi.decodeString,
      ),
      valueKey: pulumi.decodeInput(map['valueKey'], pulumi.decodeString),
    );
  }
}
