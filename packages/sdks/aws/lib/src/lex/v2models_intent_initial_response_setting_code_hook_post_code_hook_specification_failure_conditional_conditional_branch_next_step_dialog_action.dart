// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationFailureConditionalConditionalBranchNextStepDialogAction({
  /// If the dialog action is `ElicitSlot`, defines the slot to elicit from the user.
  final pulumi.Input<String?>? slotToElicit,

  /// Whether the next message for the intent is _not_ used.
  final pulumi.Input<bool?>? suppressNextMessage,

  /// Action that the bot should execute. Valid values are `ElicitIntent`, `StartIntent`, `ElicitSlot`, `EvaluateConditional`, `InvokeDialogCodeHook`, `ConfirmIntent`, `FulfillIntent`, `CloseIntent`, `EndConversation`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'slotToElicit': ?slotToElicit,
      'suppressNextMessage': ?suppressNextMessage,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slotToElicit: pulumi.decodeOptionalInput(
        map['slotToElicit'],
        pulumi.decodeString,
      ),
      suppressNextMessage: pulumi.decodeOptionalInput(
        map['suppressNextMessage'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
