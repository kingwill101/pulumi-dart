// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailCodeCallbackBeforeModelCallback({
  /// Human-readable description of the callback.
  final pulumi.Input<String?>? description,

  /// Whether the callback is disabled. Disabled callbacks are ignored by the
  /// agent.
  final pulumi.Input<bool?>? disabled,

  /// If enabled, the callback will also be executed on intermediate model
  /// outputs. This setting only affects after model callback.
  /// **ENABLE WITH CAUTION**. Typically after model callback only needs to be
  /// executed after receiving all model responses. Enabling proactive execution
  /// may have negative implication on the execution cost and latency, and
  /// should only be enabled in rare situations.
  final pulumi.Input<bool?>? proactiveExecutionEnabled,

  /// The python code to execute for the callback.
  required final pulumi.Input<String> pythonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'disabled': ?disabled,
      'proactiveExecutionEnabled': ?proactiveExecutionEnabled,
      'pythonCode': pythonCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      proactiveExecutionEnabled: pulumi.decodeOptionalInput(
        map['proactiveExecutionEnabled'],
        pulumi.decodeBool,
      ),
      pythonCode: pulumi.decodeInput(map['pythonCode'], pulumi.decodeString),
    );
  }
}
