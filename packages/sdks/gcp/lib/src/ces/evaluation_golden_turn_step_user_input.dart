// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden_turn_step_user_input_blob.dart';
import 'evaluation_golden_turn_step_user_input_event.dart';
import 'evaluation_golden_turn_step_user_input_image.dart';
import 'evaluation_golden_turn_step_user_input_tool_responses.dart';

class const EvaluationGoldenTurnStepUserInput({
  /// Audio data from the end user.
  final pulumi.Input<String?>? audio,

  /// Blob data from the end user.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepUserInputBlob?>? blob,

  /// DTMF digits from the end user.
  final pulumi.Input<String?>? dtmf,

  /// An event to be sent to the session.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepUserInputEvent?>? event,

  /// Image data from the end user.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepUserInputImage?>? image,

  /// Natural language query.
  final pulumi.Input<String?>? text,

  /// The list of tool execution results.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepUserInputToolResponses?>?
  toolResponses,

  /// Map of variables to set.
  final pulumi.Input<Map<String, String>?>? variables,

  /// Whether the session should continue.
  final pulumi.Input<bool?>? willContinue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio': ?audio,
      'blob':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepUserInputBlob,
            Map<String, dynamic>
          >(blob, (value) => value.toMap()),
      'dtmf': ?dtmf,
      'event':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepUserInputEvent,
            Map<String, dynamic>
          >(event, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepUserInputImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'text': ?text,
      'toolResponses':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepUserInputToolResponses,
            Map<String, dynamic>
          >(toolResponses, (value) => value.toMap()),
      'variables': ?variables,
      'willContinue': ?willContinue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalInput(map['audio'], pulumi.decodeString),
      blob: pulumi.decodeOptionalObjectInput(
        map['blob'],
        EvaluationGoldenTurnStepUserInputBlob.fromMap,
      ),
      dtmf: pulumi.decodeOptionalInput(map['dtmf'], pulumi.decodeString),
      event: pulumi.decodeOptionalObjectInput(
        map['event'],
        EvaluationGoldenTurnStepUserInputEvent.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        EvaluationGoldenTurnStepUserInputImage.fromMap,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
      toolResponses: pulumi.decodeOptionalObjectInput(
        map['toolResponses'],
        EvaluationGoldenTurnStepUserInputToolResponses.fromMap,
      ),
      variables: pulumi.decodeOptionalInput(
        map['variables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      willContinue: pulumi.decodeOptionalInput(
        map['willContinue'],
        pulumi.decodeBool,
      ),
    );
  }
}
