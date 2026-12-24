// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This encapsulates a metric property of the form sum(message_count) where name is message_count and function is sum
class const GoogleCloudApigeeV1CustomReportMetricResponse({
  /// aggregate function
  required final pulumi.Input<String> function,

  /// name of the metric
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'function': function, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      function: pulumi.decodeInput(map['function'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
