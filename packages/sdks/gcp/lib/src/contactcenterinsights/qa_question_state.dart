// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qa_question_answer_choice.dart';
import 'qa_question_metrics.dart';
import 'qa_question_predefined_question_config.dart';
import 'qa_question_qa_question_data_options.dart';
import 'qa_question_tuning_metadata.dart';

/// Input properties used for looking up and filtering QaQuestion resources.
class const QaQuestionState({
  /// Short, descriptive string, used in the UI where it's not practical
  /// to display the full question body. E.g., "Greeting".
  final pulumi.Input<String?>? abbreviation,

  /// A list of valid answers to the question, which the LLM must choose from.
  /// Structure is documented below.
  final pulumi.Input<List<QaQuestionAnswerChoice>?>? answerChoices,

  /// Instructions describing how to determine the answer.
  final pulumi.Input<String?>? answerInstructions,

  /// The time at which this question was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// A wrapper representing metrics calculated against a test-set on a LLM that
  /// was fine tuned for this question.
  /// Structure is documented below.
  final pulumi.Input<QaQuestionMetrics?>? metrics,

  /// Identifier. The resource name of the question.
  /// Format:
  /// projects/{project}/locations/{location}/qaScorecards/{qa_scorecard}/revisions/{revision}/qaQuestions/{qa_question}
  final pulumi.Input<String?>? name,

  /// Defines the order of the question within its parent scorecard revision.
  final pulumi.Input<int?>? order,

  /// Configuration for a predefined question. This field will only be set if the
  /// Question Type is predefined.
  /// Structure is documented below.
  final pulumi.Input<QaQuestionPredefinedQuestionConfig?>?
  predefinedQuestionConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Options for configuring the data used to generate the QA question.
  /// Structure is documented below.
  final pulumi.Input<QaQuestionQaQuestionDataOptions?>? qaQuestionDataOptions,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? qaScorecard,

  /// Question text. E.g., "Did the agent greet the customer?"
  final pulumi.Input<String?>? questionBody,

  /// The type of question.
  /// Possible values:
  /// CUSTOMIZABLE
  /// PREDEFINED
  final pulumi.Input<String?>? questionType,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? revision,

  /// Questions are tagged for categorization and scoring. Tags can either be:
  /// - Default Tags: These are predefined categories. They are identified by
  /// their string value (e.g., "BUSINESS", "COMPLIANCE", and "CUSTOMER").
  /// - Custom Tags: These are user-defined categories. They are identified by
  /// their full resource name (e.g.,
  /// projects/{project}/locations/{location}/qaQuestionTags/{qa_question_tag}).
  /// Both default and custom tags are used to group questions and to influence
  /// the scoring of each question.
  final pulumi.Input<List<String>?>? tags,

  /// Metadata about the tuning operation for the question. Will only be set if a
  /// scorecard containing this question has been tuned.
  /// Structure is documented below.
  final pulumi.Input<QaQuestionTuningMetadata?>? tuningMetadata,

  /// The most recent time at which the question was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abbreviation': ?abbreviation,
      'answerChoices':
          ?pulumi.Input.mapOptionalInputValue<
            List<QaQuestionAnswerChoice>,
            List<Map<String, dynamic>>
          >(
            answerChoices,
            (value) =>
                pulumi.Input.encodeList<
                  QaQuestionAnswerChoice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'answerInstructions': ?answerInstructions,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            QaQuestionMetrics,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
      'name': ?name,
      'order': ?order,
      'predefinedQuestionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            QaQuestionPredefinedQuestionConfig,
            Map<String, dynamic>
          >(predefinedQuestionConfig, (value) => value.toMap()),
      'project': ?project,
      'qaQuestionDataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            QaQuestionQaQuestionDataOptions,
            Map<String, dynamic>
          >(qaQuestionDataOptions, (value) => value.toMap()),
      'qaScorecard': ?qaScorecard,
      'questionBody': ?questionBody,
      'questionType': ?questionType,
      'revision': ?revision,
      'tags': ?tags,
      'tuningMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            QaQuestionTuningMetadata,
            Map<String, dynamic>
          >(tuningMetadata, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abbreviation: pulumi.decodeOptionalInput(
        map['abbreviation'],
        pulumi.decodeString,
      ),
      answerChoices: pulumi.decodeOptionalInput(
        map['answerChoices'],
        (value) =>
            pulumi.decodeObjectList(value, QaQuestionAnswerChoice.fromMap),
      ),
      answerInstructions: pulumi.decodeOptionalInput(
        map['answerInstructions'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalObjectInput(
        map['metrics'],
        QaQuestionMetrics.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      predefinedQuestionConfig: pulumi.decodeOptionalObjectInput(
        map['predefinedQuestionConfig'],
        QaQuestionPredefinedQuestionConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      qaQuestionDataOptions: pulumi.decodeOptionalObjectInput(
        map['qaQuestionDataOptions'],
        QaQuestionQaQuestionDataOptions.fromMap,
      ),
      qaScorecard: pulumi.decodeOptionalInput(
        map['qaScorecard'],
        pulumi.decodeString,
      ),
      questionBody: pulumi.decodeOptionalInput(
        map['questionBody'],
        pulumi.decodeString,
      ),
      questionType: pulumi.decodeOptionalInput(
        map['questionType'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tuningMetadata: pulumi.decodeOptionalObjectInput(
        map['tuningMetadata'],
        QaQuestionTuningMetadata.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
