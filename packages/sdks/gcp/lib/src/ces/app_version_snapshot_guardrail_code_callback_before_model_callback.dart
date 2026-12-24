// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotGuardrailCodeCallbackBeforeModelCallback({
  /// The description of the app version.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Whether summarization is disabled.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// If enabled, the callback will also be executed on intermediate model
  /// outputs. This setting only affects after model callback.
  /// **ENABLE WITH CAUTION**. Typically after model callback only needs to be
  /// executed after receiving all model responses. Enabling proactive execution
  /// may have negative implication on the execution cost and latency, and
  /// should only be enabled in rare situations.
  final pulumi.Input<bool?>? proactiveExecutionEnabled,

  /// (Output)
  /// The Python code to execute for the tool.
  final pulumi.Input<String?>? pythonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'disabled': ?disabled,
      'proactiveExecutionEnabled': ?proactiveExecutionEnabled,
      'pythonCode': ?pythonCode,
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
      pythonCode: pulumi.decodeOptionalInput(
        map['pythonCode'],
        pulumi.decodeString,
      ),
    );
  }
}
