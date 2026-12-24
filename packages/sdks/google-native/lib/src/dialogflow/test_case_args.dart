// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3_conversation_turn.dart';
import 'google_cloud_dialogflow_cx_v3_test_case_result.dart';
import 'google_cloud_dialogflow_cx_v3_test_config.dart';

/// {@template pulumi_dialogflow_v3_test_case_args_doc}
/// The set of arguments for TestCase.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3_test_case_args_doc}
class const TestCaseArgs({
  required final pulumi.Input<String> agentId,

  /// The human-readable name of the test case, unique within the agent. Limit of 200 characters.
  required final pulumi.Input<String> displayName,

  /// The latest test result.
  final pulumi.Input<GoogleCloudDialogflowCxV3TestCaseResult?>? lastTestResult,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the test case. TestCases.CreateTestCase will populate the name automatically. Otherwise use format: `projects//locations//agents/ /testCases/`.
  final pulumi.Input<String?>? name,

  /// Additional freeform notes about the test case. Limit of 400 characters.
  final pulumi.Input<String?>? notes,
  final pulumi.Input<String?>? project,

  /// Tags are short descriptions that users may apply to test cases for organizational and filtering purposes. Each tag should start with "#" and has a limit of 30 characters.
  final pulumi.Input<List<String>?>? tags,

  /// The conversation turns uttered when the test case was created, in chronological order. These include the canonical set of agent utterances that should occur when the agent is working properly.
  final pulumi.Input<List<GoogleCloudDialogflowCxV3ConversationTurn>?>?
  testCaseConversationTurns,

  /// Config for the test case.
  final pulumi.Input<GoogleCloudDialogflowCxV3TestConfig?>? testConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'displayName': displayName,
      'lastTestResult':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3TestCaseResult,
            Map<String, dynamic>
          >(lastTestResult, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'notes': ?notes,
      'project': ?project,
      'tags': ?tags,
      'testCaseConversationTurns':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowCxV3ConversationTurn>,
            List<Map<String, dynamic>>
          >(
            testCaseConversationTurns,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3ConversationTurn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3TestConfig,
            Map<String, dynamic>
          >(testConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      lastTestResult: pulumi.decodeOptionalObjectInput(
        map['lastTestResult'],
        GoogleCloudDialogflowCxV3TestCaseResult.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testCaseConversationTurns: pulumi.decodeOptionalInput(
        map['testCaseConversationTurns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3ConversationTurn.fromMap,
        ),
      ),
      testConfig: pulumi.decodeOptionalObjectInput(
        map['testConfig'],
        GoogleCloudDialogflowCxV3TestConfig.fromMap,
      ),
    );
  }
}
