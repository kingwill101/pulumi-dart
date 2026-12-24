// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This encapsulates a metric property of the form sum(message_count) where name is message_count and function is sum
class const GoogleCloudApigeeV1CustomReportMetric({
  /// aggregate function
  final pulumi.Input<String?>? function,

  /// name of the metric
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'function': ?function, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      function: pulumi.decodeOptionalInput(
        map['function'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
