// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationFailureConditionalConditionalBranchResponseMessageGroupVariationImageResponseCardButton({
  /// Text that appears on the button. Use this to tell the user what value is returned when they choose this button.
  required final pulumi.Input<String> text,

  /// Value returned to Amazon Lex when the user chooses this button. This must be one of the slot values configured for the slot.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
