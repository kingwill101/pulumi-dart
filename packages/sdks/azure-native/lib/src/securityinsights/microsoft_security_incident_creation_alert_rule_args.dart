// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_microsoft_security_incident_creation_alert_rule_args_doc}
/// The set of arguments for MicrosoftSecurityIncidentCreationAlertRule.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_microsoft_security_incident_creation_alert_rule_args_doc}
class const MicrosoftSecurityIncidentCreationAlertRuleArgs({
  /// The Name of the alert rule template used to create this rule.
  final pulumi.Input<String?>? alertRuleTemplateName,

  /// The description of the alert rule.
  final pulumi.Input<String?>? description,

  /// The display name for alerts created by this alert rule.
  required final pulumi.Input<String> displayName,

  /// the alerts' displayNames on which the cases will not be generated
  final pulumi.Input<List<String>?>? displayNamesExcludeFilter,

  /// the alerts' displayNames on which the cases will be generated
  final pulumi.Input<List<String>?>? displayNamesFilter,

  /// Determines whether this alert rule is enabled or disabled.
  required final pulumi.Input<bool> enabled,

  /// The kind of the alert rule
  /// Expected value is 'MicrosoftSecurityIncidentCreation'.
  required final pulumi.Input<String> kind,

  /// The alerts' productName on which the cases will be generated
  required final pulumi.Input<dynamic> productFilter,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Alert rule ID
  final pulumi.Input<String?>? ruleId,

  /// the alerts' severities on which the cases will be generated
  final pulumi.Input<List<dynamic>?>? severitiesFilter,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleTemplateName': ?alertRuleTemplateName,
      'description': ?description,
      'displayName': displayName,
      'displayNamesExcludeFilter': ?displayNamesExcludeFilter,
      'displayNamesFilter': ?displayNamesFilter,
      'enabled': enabled,
      'kind': kind,
      'productFilter': productFilter,
      'resourceGroupName': resourceGroupName,
      'ruleId': ?ruleId,
      'severitiesFilter': ?severitiesFilter,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleTemplateName: pulumi.decodeOptionalInput(
        map['alertRuleTemplateName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      displayNamesExcludeFilter: pulumi.decodeOptionalInput(
        map['displayNamesExcludeFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayNamesFilter: pulumi.decodeOptionalInput(
        map['displayNamesFilter'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      productFilter: pulumi.decodeInput(map['productFilter'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      severitiesFilter: pulumi.decodeOptionalInput(
        map['severitiesFilter'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
