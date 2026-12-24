// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_conversation_turn_response.dart';

/// Represents a result from running a test case in an agent environment.
class const GoogleCloudDialogflowCxV3beta1TestCaseResultResponse({
  /// The conversation turns uttered during the test case replay in chronological order.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1ConversationTurnResponse>
  >
  conversationTurns,

  /// Environment where the test was run. If not set, it indicates the draft environment.
  required final pulumi.Input<String> environment,

  /// The resource name for the test case result. Format: `projects//locations//agents//testCases/ /results/`.
  required final pulumi.Input<String> name,

  /// Whether the test case passed in the agent environment.
  required final pulumi.Input<String> testResult,

  /// The time that the test was run.
  required final pulumi.Input<String> testTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationTurns':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1ConversationTurnResponse>,
            List<Map<String, dynamic>>
          >(
            conversationTurns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1ConversationTurnResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': environment,
      'name': name,
      'testResult': testResult,
      'testTime': testTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationTurns: pulumi.decodeInput(
        map['conversationTurns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ConversationTurnResponse.fromMap,
        ),
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      testResult: pulumi.decodeInput(map['testResult'], pulumi.decodeString),
      testTime: pulumi.decodeInput(map['testTime'], pulumi.decodeString),
    );
  }
}
