// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_conversation_turn_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_test_case_result_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_test_config_response.dart';

/// Result data returned by getTestCase.
class const GetTestCaseDialogflowV3beta1Result({
  /// When the test was created.
  final String? creationTime,

  /// The human-readable name of the test case, unique within the agent. Limit of 200 characters.
  final String? displayName,

  /// The latest test result.
  final GoogleCloudDialogflowCxV3beta1TestCaseResultResponse? lastTestResult,

  /// The unique identifier of the test case. TestCases.CreateTestCase will populate the name automatically. Otherwise use format: `projects//locations//agents/ /testCases/`.
  final String? name,

  /// Additional freeform notes about the test case. Limit of 400 characters.
  final String? notes,

  /// Tags are short descriptions that users may apply to test cases for organizational and filtering purposes. Each tag should start with "#" and has a limit of 30 characters.
  final List<String>? tags,

  /// The conversation turns uttered when the test case was created, in chronological order. These include the canonical set of agent utterances that should occur when the agent is working properly.
  final List<GoogleCloudDialogflowCxV3beta1ConversationTurnResponse>?
  testCaseConversationTurns,

  /// Config for the test case.
  final GoogleCloudDialogflowCxV3beta1TestConfigResponse? testConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'displayName': ?displayName,
      'lastTestResult': ?lastTestResult?.toMap(),
      'name': ?name,
      'notes': ?notes,
      'tags': ?tags,
      'testCaseConversationTurns': ?switch (testCaseConversationTurns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowCxV3beta1ConversationTurnResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'testConfig': ?testConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastTestResult: pulumi.decodeNullableObject(
        map['lastTestResult'],
        GoogleCloudDialogflowCxV3beta1TestCaseResultResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testCaseConversationTurns: pulumi.decodeOptional(
        map['testCaseConversationTurns'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1ConversationTurnResponse.fromMap,
        ),
      ),
      testConfig: pulumi.decodeNullableObject(
        map['testConfig'],
        GoogleCloudDialogflowCxV3beta1TestConfigResponse.fromMap,
      ),
    );
  }
}
