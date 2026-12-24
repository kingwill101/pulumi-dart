// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node Affinity: the configuration of desired nodes onto which this Instance could be scheduled.
class const SchedulingNodeAffinityResponseComputeBeta({
  /// Corresponds to the label key of Node resource.
  required final pulumi.Input<String> key,

  /// Defines the operation of node selection. Valid operators are IN for affinity and NOT_IN for anti-affinity.
  required final pulumi.Input<String> operator,

  /// Corresponds to the label values of Node resource.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'operator': operator,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
