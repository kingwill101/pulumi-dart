// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/label_selector.dart';

/// MetricIdentifier defines the name and optionally selector for a metric
class const MetricIdentifierAutoscalingV2beta2({
  /// name is the name of the given metric
  required final pulumi.Input<String> name,

  /// selector is the string-encoded form of a standard kubernetes label selector for the given metric When set, it is passed as an additional parameter to the metrics server for more specific metrics scoping. When unset, just the metricName will be used to gather metrics.
  final pulumi.Input<LabelSelector?>? selector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelector.fromMap,
      ),
    );
  }
}
