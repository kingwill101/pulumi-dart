// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentConfirmationSettingElicitationCodeHook({
  /// Whether a Lambda function should be invoked for the dialog.
  final pulumi.Input<bool?>? enableCodeHookInvocation,

  /// Label that indicates the dialog step from which the dialog code hook is happening.
  final pulumi.Input<String?>? invocationLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableCodeHookInvocation': ?enableCodeHookInvocation,
      'invocationLabel': ?invocationLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCodeHookInvocation: pulumi.decodeOptionalInput(
        map['enableCodeHookInvocation'],
        pulumi.decodeBool,
      ),
      invocationLabel: pulumi.decodeOptionalInput(
        map['invocationLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
