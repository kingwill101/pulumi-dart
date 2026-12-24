// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'governance_rule_email_notification.dart';
import 'governance_rule_owner_source.dart';

/// {@template pulumi_security_governance_rule_args_doc}
/// The set of arguments for GovernanceRule.
/// {@endtemplate}
/// {@macro pulumi_security_governance_rule_args_doc}
class const GovernanceRuleArgs({
  /// The governance rule conditionSets - see examples
  required final pulumi.Input<List<dynamic>> conditionSets,

  /// Description of the governance rule
  final pulumi.Input<String?>? description,

  /// Display name of the governance rule
  required final pulumi.Input<String> displayName,

  /// Excluded scopes, filter out the descendants of the scope (on management scopes)
  final pulumi.Input<List<String>?>? excludedScopes,

  /// The email notifications settings for the governance rule, states whether to disable notifications for mangers and owners
  final pulumi.Input<GovernanceRuleEmailNotification?>?
  governanceEmailNotification,

  /// Defines whether the rule is management scope rule (master connector as a single scope or management scope)
  final pulumi.Input<bool?>? includeMemberScopes,

  /// Defines whether the rule is active/inactive
  final pulumi.Input<bool?>? isDisabled,

  /// Defines whether there is a grace period on the governance rule
  final pulumi.Input<bool?>? isGracePeriod,

  /// The owner source for the governance rule - e.g. Manually by user@contoso.com - see example
  required final pulumi.Input<GovernanceRuleOwnerSource> ownerSource,

  /// Governance rule remediation timeframe - this is the time that will affect on the grace-period duration e.g. 7.00:00:00 - means 7 days
  final pulumi.Input<String?>? remediationTimeframe,

  /// The governance rule key - unique key for the standard governance rule (GUID)
  final pulumi.Input<String?>? ruleId,

  /// The governance rule priority, priority to the lower number. Rules with the same priority on the same scope will not be allowed
  required final pulumi.Input<int> rulePriority,

  /// The rule type of the governance rule, defines the source of the rule e.g. Integrated
  required final pulumi.Input<dynamic> ruleType,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,

  /// The governance rule source, what the rule affects, e.g. Assessments
  required final pulumi.Input<dynamic> sourceResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionSets': conditionSets,
      'description': ?description,
      'displayName': displayName,
      'excludedScopes': ?excludedScopes,
      'governanceEmailNotification':
          ?pulumi.Input.mapOptionalInputValue<
            GovernanceRuleEmailNotification,
            Map<String, dynamic>
          >(governanceEmailNotification, (value) => value.toMap()),
      'includeMemberScopes': ?includeMemberScopes,
      'isDisabled': ?isDisabled,
      'isGracePeriod': ?isGracePeriod,
      'ownerSource':
          pulumi.Input.mapInputValue<
            GovernanceRuleOwnerSource,
            Map<String, dynamic>
          >(ownerSource, (value) => value.toMap()),
      'remediationTimeframe': ?remediationTimeframe,
      'ruleId': ?ruleId,
      'rulePriority': rulePriority,
      'ruleType': ruleType,
      'scope': scope,
      'sourceResourceType': sourceResourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionSets: pulumi.decodeInput(
        map['conditionSets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      excludedScopes: pulumi.decodeOptionalInput(
        map['excludedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      governanceEmailNotification: pulumi.decodeOptionalObjectInput(
        map['governanceEmailNotification'],
        GovernanceRuleEmailNotification.fromMap,
      ),
      includeMemberScopes: pulumi.decodeOptionalInput(
        map['includeMemberScopes'],
        pulumi.decodeBool,
      ),
      isDisabled: pulumi.decodeOptionalInput(
        map['isDisabled'],
        pulumi.decodeBool,
      ),
      isGracePeriod: pulumi.decodeOptionalInput(
        map['isGracePeriod'],
        pulumi.decodeBool,
      ),
      ownerSource: pulumi.decodeObjectInput(
        map['ownerSource'],
        GovernanceRuleOwnerSource.fromMap,
      ),
      remediationTimeframe: pulumi.decodeOptionalInput(
        map['remediationTimeframe'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      rulePriority: pulumi.decodeInput(map['rulePriority'], pulumi.decodeInt),
      ruleType: pulumi.decodeInput(map['ruleType'], (value) => value),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sourceResourceType: pulumi.decodeInput(
        map['sourceResourceType'],
        (value) => value,
      ),
    );
  }
}
