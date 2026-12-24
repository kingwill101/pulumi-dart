// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'governance_rule_email_notification_response.dart';
import 'governance_rule_metadata_response.dart';
import 'governance_rule_owner_source_response.dart';
import 'system_data_response.dart';

/// Result data returned by getGovernanceRule.
class const GetGovernanceRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The governance rule conditionSets - see examples
  final List<dynamic>? conditionSets,

  /// Description of the governance rule
  final String? description,

  /// Display name of the governance rule
  final String? displayName,

  /// Excluded scopes, filter out the descendants of the scope (on management scopes)
  final List<String>? excludedScopes,

  /// The email notifications settings for the governance rule, states whether to disable notifications for mangers and owners
  final GovernanceRuleEmailNotificationResponse? governanceEmailNotification,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Defines whether the rule is management scope rule (master connector as a single scope or management scope)
  final bool? includeMemberScopes,

  /// Defines whether the rule is active/inactive
  final bool? isDisabled,

  /// Defines whether there is a grace period on the governance rule
  final bool? isGracePeriod,

  /// The governance rule metadata
  final GovernanceRuleMetadataResponse? metadata,

  /// The name of the resource
  final String? name,

  /// The owner source for the governance rule - e.g. Manually by user@contoso.com - see example
  final GovernanceRuleOwnerSourceResponse? ownerSource,

  /// Governance rule remediation timeframe - this is the time that will affect on the grace-period duration e.g. 7.00:00:00 - means 7 days
  final String? remediationTimeframe,

  /// The governance rule priority, priority to the lower number. Rules with the same priority on the same scope will not be allowed
  final int? rulePriority,

  /// The rule type of the governance rule, defines the source of the rule e.g. Integrated
  final String? ruleType,

  /// The governance rule source, what the rule affects, e.g. Assessments
  final String? sourceResourceType,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tenantId (GUID)
  final String? tenantId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'conditionSets': ?conditionSets,
      'description': ?description,
      'displayName': ?displayName,
      'excludedScopes': ?excludedScopes,
      'governanceEmailNotification': ?governanceEmailNotification?.toMap(),
      'id': ?id,
      'includeMemberScopes': ?includeMemberScopes,
      'isDisabled': ?isDisabled,
      'isGracePeriod': ?isGracePeriod,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'ownerSource': ?ownerSource?.toMap(),
      'remediationTimeframe': ?remediationTimeframe,
      'rulePriority': ?rulePriority,
      'ruleType': ?ruleType,
      'sourceResourceType': ?sourceResourceType,
      'systemData': ?systemData?.toMap(),
      'tenantId': ?tenantId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conditionSets: pulumi.decodeOptional(
        map['conditionSets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      excludedScopes: pulumi.decodeOptional(
        map['excludedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      governanceEmailNotification: pulumi.decodeNullableObject(
        map['governanceEmailNotification'],
        GovernanceRuleEmailNotificationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeMemberScopes: pulumi.decodeOptional(
        map['includeMemberScopes'],
        pulumi.decodeBool,
      ),
      isDisabled: pulumi.decodeOptional(map['isDisabled'], pulumi.decodeBool),
      isGracePeriod: pulumi.decodeOptional(
        map['isGracePeriod'],
        pulumi.decodeBool,
      ),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        GovernanceRuleMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerSource: pulumi.decodeNullableObject(
        map['ownerSource'],
        GovernanceRuleOwnerSourceResponse.fromMap,
      ),
      remediationTimeframe: pulumi.decodeOptional(
        map['remediationTimeframe'],
        pulumi.decodeString,
      ),
      rulePriority: pulumi.decodeOptional(
        map['rulePriority'],
        pulumi.decodeInt,
      ),
      ruleType: pulumi.decodeOptional(map['ruleType'], pulumi.decodeString),
      sourceResourceType: pulumi.decodeOptional(
        map['sourceResourceType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
