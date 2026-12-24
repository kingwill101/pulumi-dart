// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_definition.dart';

/// {@template pulumi_operationalinsights_summary_log_args_doc}
/// The set of arguments for SummaryLog.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_summary_log_args_doc}
class const SummaryLogArgs({
  /// The description of the Summary rule.
  final pulumi.Input<String?>? description,

  /// The display name of the Summary rule.
  final pulumi.Input<String?>? displayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Rule definition parameters.
  final pulumi.Input<RuleDefinition?>? ruleDefinition,

  /// SummaryRules rule type: User.
  final pulumi.Input<dynamic>? ruleType,

  /// The name of the summary logs. Must not contain '/'.
  final pulumi.Input<String?>? summaryLogsName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'resourceGroupName': resourceGroupName,
      'ruleDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            RuleDefinition,
            Map<String, dynamic>
          >(ruleDefinition, (value) => value.toMap()),
      'ruleType': ?ruleType,
      'summaryLogsName': ?summaryLogsName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleDefinition: pulumi.decodeOptionalObjectInput(
        map['ruleDefinition'],
        RuleDefinition.fromMap,
      ),
      ruleType: pulumi.decodeOptionalInput(map['ruleType'], (value) => value),
      summaryLogsName: pulumi.decodeOptionalInput(
        map['summaryLogsName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
