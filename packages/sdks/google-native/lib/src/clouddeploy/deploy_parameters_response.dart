// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DeployParameters contains deploy parameters information.
class const DeployParametersResponse({
  /// Optional. Deploy parameters are applied to targets with match labels. If unspecified, deploy parameters are applied to all targets (including child targets of a multi-target).
  required final pulumi.Input<Map<String, String>> matchTargetLabels,

  /// Values are deploy parameters in key-value pairs.
  required final pulumi.Input<Map<String, String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchTargetLabels': matchTargetLabels,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchTargetLabels: pulumi.decodeInput(
        map['matchTargetLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
