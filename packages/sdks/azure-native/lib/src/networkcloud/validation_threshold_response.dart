// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ValidationThresholdResponse({
  /// Selection of how the type evaluation is applied to the cluster calculation.
  required final pulumi.Input<String> grouping,

  /// Selection of how the threshold should be evaluated.
  required final pulumi.Input<String> type,

  /// The numeric threshold value.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grouping': grouping,
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grouping: pulumi.decodeInput(map['grouping'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
