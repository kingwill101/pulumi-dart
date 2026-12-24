// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define behaviors for DTMF (dual tone multi frequency).
class const GoogleCloudDialogflowCxV3beta1AdvancedSettingsDtmfSettingsResponse({
  /// If true, incoming audio is processed for DTMF (dual tone multi frequency) events. For example, if the caller presses a button on their telephone keypad and DTMF processing is enabled, Dialogflow will detect the event (e.g. a "3" was pressed) in the incoming audio and pass the event to the bot to drive business logic (e.g. when 3 is pressed, return the account balance).
  required final pulumi.Input<bool> enabled,

  /// The digit that terminates a DTMF digit sequence.
  required final pulumi.Input<String> finishDigit,

  /// Max length of DTMF digits.
  required final pulumi.Input<int> maxDigits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'finishDigit': finishDigit,
      'maxDigits': maxDigits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      finishDigit: pulumi.decodeInput(map['finishDigit'], pulumi.decodeString),
      maxDigits: pulumi.decodeInput(map['maxDigits'], pulumi.decodeInt),
    );
  }
}
