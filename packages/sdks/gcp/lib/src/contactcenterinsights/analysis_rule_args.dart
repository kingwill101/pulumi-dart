// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_rule_annotator_selector.dart';

/// {@template pulumi_contactcenterinsights_analysis_rule_analysis_rule_args_doc}
/// The set of arguments for AnalysisRule.
/// {@endtemplate}
/// {@macro pulumi_contactcenterinsights_analysis_rule_analysis_rule_args_doc}
class const AnalysisRuleArgs({
  /// If true, apply this rule to conversations. Otherwise, this rule is
  /// inactive and saved as a draft.
  final pulumi.Input<bool?>? active,

  /// Percentage of conversations that we should apply this analysis setting
  /// automatically, between [0, 1]. For example, 0.1 means 10%. Conversations
  /// are sampled in a determenestic way. The original runtimePercentage &
  /// upload percentage will be replaced by defining filters on the conversation.
  final pulumi.Input<double?>? analysisPercentage,

  /// Selector of all available annotators and phrase matchers to run.
  /// Structure is documented below.
  final pulumi.Input<AnalysisRuleAnnotatorSelector?>? annotatorSelector,

  /// Filter for the conversations that should apply this analysis
  /// rule. An empty filter means this analysis rule applies to all
  /// conversations.
  /// Refer to https://cloud.google.com/contact-center/insights/docs/filtering
  /// for details.
  final pulumi.Input<String?>? conversationFilter,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Display Name of the analysis rule.
  final pulumi.Input<String?>? displayName,

  /// Location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'analysisPercentage': ?analysisPercentage,
      'annotatorSelector':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisRuleAnnotatorSelector,
            Map<String, dynamic>
          >(annotatorSelector, (value) => value.toMap()),
      'conversationFilter': ?conversationFilter,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      analysisPercentage: pulumi.decodeOptionalInput(
        map['analysisPercentage'],
        pulumi.decodeNumber,
      ),
      annotatorSelector: pulumi.decodeOptionalObjectInput(
        map['annotatorSelector'],
        AnalysisRuleAnnotatorSelector.fromMap,
      ),
      conversationFilter: pulumi.decodeOptionalInput(
        map['conversationFilter'],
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
