// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_conversation_turn.dart';
import 'google_cloud_dialogflow_cx_v3beta1_test_case_result_test_result.dart';

/// Represents a result from running a test case in an agent environment.
class const GoogleCloudDialogflowCxV3beta1TestCaseResult({
  /// The conversation turns uttered during the test case replay in chronological order.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3beta1ConversationTurn>?>?
  conversationTurns,

  /// Environment where the test was run. If not set, it indicates the draft environment.
  final pulumi.Input<String?>? environment,

  /// The resource name for the test case result. Format: `projects//locations//agents//testCases/ /results/`.
  final pulumi.Input<String?>? name,

  /// Whether the test case passed in the agent environment.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1TestCaseResultTestResult?>?
  testResult,

  /// The time that the test was run.
  final pulumi.Input<String?>? testTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationTurns':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3beta1ConversationTurn>,
            List<Map<String, dynamic>>
          >(
            conversationTurns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1ConversationTurn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environment': ?environment,
      'name': ?name,
      'testResult':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1TestCaseResultTestResult,
            String
          >(testResult, (value) => value.wireValue),
      'testTime': ?testTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationTurns: pulumi.decodeOptionalInput(
        map['conversationTurns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ConversationTurn.fromMap,
        ),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      testResult: pulumi.decodeEnumOptionalInput(
        map['testResult'],
        GoogleCloudDialogflowCxV3beta1TestCaseResultTestResult.fromValue,
      ),
      testTime: pulumi.decodeOptionalInput(
        map['testTime'],
        pulumi.decodeString,
      ),
    );
  }
}
