// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result of Stage execution
class const StageStatusResponse({
  /// Error message
  final pulumi.Input<String?>? errorMessage,

  /// The inputs of the StageHistory, Inputs holds a key-value map of user-defined parameters for the initial stage
  final pulumi.Input<dynamic>? inputs,

  /// whether this stage is active or inactive
  final pulumi.Input<String?>? isActive,

  /// Next stage
  final pulumi.Input<String?>? nextstage,

  /// The outputs of the StageHistory, it is different as the different input stages.
  final pulumi.Input<dynamic>? outputs,

  /// Current stage
  final pulumi.Input<String?>? stage,

  /// Deployment status
  final pulumi.Input<int?>? status,

  /// Status message
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorMessage': ?errorMessage,
      'inputs': ?inputs,
      'isActive': ?isActive,
      'nextstage': ?nextstage,
      'outputs': ?outputs,
      'stage': ?stage,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      inputs: pulumi.decodeOptionalInput(map['inputs'], (value) => value),
      isActive: pulumi.decodeOptionalInput(
        map['isActive'],
        pulumi.decodeString,
      ),
      nextstage: pulumi.decodeOptionalInput(
        map['nextstage'],
        pulumi.decodeString,
      ),
      outputs: pulumi.decodeOptionalInput(map['outputs'], (value) => value),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeInt),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
