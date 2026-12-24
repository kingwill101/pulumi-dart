// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StateMachineLoggingConfiguration({
  /// Determines whether execution data is included in your log. When set to `false`, data is excluded.
  final pulumi.Input<bool?>? includeExecutionData,

  /// Defines which category of execution history events are logged. Valid values: `ALL`, `ERROR`, `FATAL`, `OFF`
  final pulumi.Input<String?>? level,

  /// ARN of a CloudWatch log group. Make sure the State Machine has the correct IAM policies for logging. The ARN must end with `:*`
  final pulumi.Input<String?>? logDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeExecutionData': ?includeExecutionData,
      'level': ?level,
      'logDestination': ?logDestination,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeExecutionData: pulumi.decodeOptionalInput(
        map['includeExecutionData'],
        pulumi.decodeBool,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      logDestination: pulumi.decodeOptionalInput(
        map['logDestination'],
        pulumi.decodeString,
      ),
    );
  }
}
