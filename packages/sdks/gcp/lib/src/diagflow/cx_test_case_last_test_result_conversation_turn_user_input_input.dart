// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_test_case_last_test_result_conversation_turn_user_input_input_dtmf.dart';
import 'cx_test_case_last_test_result_conversation_turn_user_input_input_event.dart';
import 'cx_test_case_last_test_result_conversation_turn_user_input_input_text.dart';

class const CxTestCaseLastTestResultConversationTurnUserInputInput({
  /// The DTMF event to be handled.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnUserInputInputDtmf?
  >?
  dtmf,

  /// The event to be triggered.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnUserInputInputEvent?
  >?
  event,

  /// The language of the input. See [Language Support](https://cloud.google.com/dialogflow/cx/docs/reference/language) for a list of the currently supported language codes.
  /// Note that queries in the same session do not necessarily need to specify the same language.
  final pulumi.Input<String?>? languageCode,

  /// The natural language text to be processed.
  /// Structure is documented below.
  final pulumi.Input<
    CxTestCaseLastTestResultConversationTurnUserInputInputText?
  >?
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dtmf':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnUserInputInputDtmf,
            Map<String, dynamic>
          >(dtmf, (value) => value.toMap()),
      'event':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnUserInputInputEvent,
            Map<String, dynamic>
          >(event, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseLastTestResultConversationTurnUserInputInputText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dtmf: pulumi.decodeOptionalObjectInput(
        map['dtmf'],
        CxTestCaseLastTestResultConversationTurnUserInputInputDtmf.fromMap,
      ),
      event: pulumi.decodeOptionalObjectInput(
        map['event'],
        CxTestCaseLastTestResultConversationTurnUserInputInputEvent.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        CxTestCaseLastTestResultConversationTurnUserInputInputText.fromMap,
      ),
    );
  }
}
