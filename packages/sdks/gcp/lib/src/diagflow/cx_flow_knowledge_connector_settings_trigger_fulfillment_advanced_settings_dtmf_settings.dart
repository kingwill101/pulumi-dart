// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxFlowKnowledgeConnectorSettingsTriggerFulfillmentAdvancedSettingsDtmfSettings({
  /// If true, incoming audio is processed for DTMF (dual tone multi frequtectency) events. For example, if the caller presses a button on their telephone keypad and DTMF processing is enabled, Dialogflow will de the event (e.g. a "3" was pressed) in the incoming audio and pass the event to the bot to drive business logic (e.g. when 3 is pressed, return the account balance).
  final pulumi.Input<bool?>? enabled,

  /// Endpoint timeout setting for matching dtmf input to regex.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.500s".
  final pulumi.Input<String?>? endpointingTimeoutDuration,

  /// The digit that terminates a DTMF digit sequence.
  final pulumi.Input<String?>? finishDigit,

  /// Interdigit timeout setting for matching dtmf input to regex.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.500s".
  final pulumi.Input<String?>? interdigitTimeoutDuration,

  /// Max length of DTMF digits.
  final pulumi.Input<int?>? maxDigits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpointingTimeoutDuration': ?endpointingTimeoutDuration,
      'finishDigit': ?finishDigit,
      'interdigitTimeoutDuration': ?interdigitTimeoutDuration,
      'maxDigits': ?maxDigits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointingTimeoutDuration: pulumi.decodeOptionalInput(
        map['endpointingTimeoutDuration'],
        pulumi.decodeString,
      ),
      finishDigit: pulumi.decodeOptionalInput(
        map['finishDigit'],
        pulumi.decodeString,
      ),
      interdigitTimeoutDuration: pulumi.decodeOptionalInput(
        map['interdigitTimeoutDuration'],
        pulumi.decodeString,
      ),
      maxDigits: pulumi.decodeOptionalInput(map['maxDigits'], pulumi.decodeInt),
    );
  }
}
