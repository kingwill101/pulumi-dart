// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionScalingConfigFunctionScalingConfig({
  /// Maximum number of execution environments that can be provisioned for the function.
  final pulumi.Input<int?>? maxExecutionEnvironments,

  /// Minimum number of execution environments to maintain for the function.
  final pulumi.Input<int?>? minExecutionEnvironments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxExecutionEnvironments': ?maxExecutionEnvironments,
      'minExecutionEnvironments': ?minExecutionEnvironments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxExecutionEnvironments: pulumi.decodeOptionalInput(
        map['maxExecutionEnvironments'],
        pulumi.decodeInt,
      ),
      minExecutionEnvironments: pulumi.decodeOptionalInput(
        map['minExecutionEnvironments'],
        pulumi.decodeInt,
      ),
    );
  }
}
