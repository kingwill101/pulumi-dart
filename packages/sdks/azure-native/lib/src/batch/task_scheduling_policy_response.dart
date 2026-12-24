// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how tasks should be distributed across compute nodes.
class TaskSchedulingPolicyResponse {
  /// How tasks should be distributed across compute nodes.
  final pulumi.Input<String> nodeFillType;

  /// Creates a new [TaskSchedulingPolicyResponse].
  /// [nodeFillType] How tasks should be distributed across compute nodes.
  new({pulumi.Input<String>? nodeFillType})
    : nodeFillType = nodeFillType ?? pulumi.Input.fromValue('Spread');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeFillType': nodeFillType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeFillType: pulumi.decodeInput(
        map['nodeFillType'],
        pulumi.decodeString,
      ),
    );
  }
}
