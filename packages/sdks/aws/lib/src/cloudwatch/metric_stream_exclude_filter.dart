// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricStreamExcludeFilter({
  /// An array that defines the metrics you want to exclude for this metric namespace
  final pulumi.Input<List<String>?>? metricNames,

  /// Name of the metric namespace in the filter.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricNames': ?metricNames,
      'namespace': namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricNames: pulumi.decodeOptionalInput(
        map['metricNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
