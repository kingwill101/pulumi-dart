// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_test_case_last_test_result.dart';
import 'cx_test_case_test_case_conversation_turn.dart';
import 'cx_test_case_test_config.dart';

/// Input properties used for looking up and filtering CxTestCase resources.
class const CxTestCaseState({
  /// When the test was created. A timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The human-readable name of the test case, unique within the agent. Limit of 200 characters.
  final pulumi.Input<String?>? displayName,

  /// The latest test result.
  /// Structure is documented below.
  final pulumi.Input<List<CxTestCaseLastTestResult>?>? lastTestResults,

  /// The unique identifier of the page.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;/pages/&lt;Page ID&gt;.
  final pulumi.Input<String?>? name,

  /// Additional freeform notes about the test case. Limit of 400 characters.
  final pulumi.Input<String?>? notes,

  /// The agent to create the test case for.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;.
  final pulumi.Input<String?>? parent,

  /// Tags are short descriptions that users may apply to test cases for organizational and filtering purposes.
  /// Each tag should start with "#" and has a limit of 30 characters
  final pulumi.Input<List<String>?>? tags,

  /// The conversation turns uttered when the test case was created, in chronological order. These include the canonical set of agent utterances that should occur when the agent is working properly.
  /// Structure is documented below.
  final pulumi.Input<List<CxTestCaseTestCaseConversationTurn>?>?
  testCaseConversationTurns,

  /// Config for the test case.
  /// Structure is documented below.
  final pulumi.Input<CxTestCaseTestConfig?>? testConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTime': ?creationTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'lastTestResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<CxTestCaseLastTestResult>,
            List<Map<String, dynamic>>
          >(
            lastTestResults,
            (value) =>
                pulumi.Input.encodeList<
                  CxTestCaseLastTestResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'notes': ?notes,
      'parent': ?parent,
      'tags': ?tags,
      'testCaseConversationTurns':
          ?pulumi.Input.mapOptionalInputValue<
            List<CxTestCaseTestCaseConversationTurn>,
            List<Map<String, dynamic>>
          >(
            testCaseConversationTurns,
            (value) =>
                pulumi.Input.encodeList<
                  CxTestCaseTestCaseConversationTurn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'testConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CxTestCaseTestConfig,
            Map<String, dynamic>
          >(testConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      lastTestResults: pulumi.decodeOptionalInput(
        map['lastTestResults'],
        (value) =>
            pulumi.decodeObjectList(value, CxTestCaseLastTestResult.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      testCaseConversationTurns: pulumi.decodeOptionalInput(
        map['testCaseConversationTurns'],
        (value) => pulumi.decodeObjectList(
          value,
          CxTestCaseTestCaseConversationTurn.fromMap,
        ),
      ),
      testConfig: pulumi.decodeOptionalObjectInput(
        map['testConfig'],
        CxTestCaseTestConfig.fromMap,
      ),
    );
  }
}
