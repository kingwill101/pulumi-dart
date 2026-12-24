// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AutoScale settings for the pool.
class const AutoScaleSettingsResponse({
  /// If omitted, the default value is 15 minutes (PT15M).
  final pulumi.Input<String?>? evaluationInterval,

  /// A formula for the desired number of compute nodes in the pool.
  required final pulumi.Input<String> formula,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationInterval': ?evaluationInterval,
      'formula': formula,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationInterval: pulumi.decodeOptionalInput(
        map['evaluationInterval'],
        pulumi.decodeString,
      ),
      formula: pulumi.decodeInput(map['formula'], pulumi.decodeString),
    );
  }
}
