// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepIntentSlotValue({
  /// Value that Amazon Lex determines for the slot. The actual value depends on the setting of the value selection strategy for the bot. You can choose to use the value entered by the user, or you can have Amazon Lex choose the first value in the resolvedValues list.
  final pulumi.Input<String?>? interpretedValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interpretedValue': ?interpretedValue};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interpretedValue: pulumi.decodeOptionalInput(
        map['interpretedValue'],
        pulumi.decodeString,
      ),
    );
  }
}
