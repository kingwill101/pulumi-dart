// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_alert_rule_ms_security_incident_alert_rule_ms_security_incident_args_doc}
/// The set of arguments for AlertRuleMsSecurityIncident.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_ms_security_incident_alert_rule_ms_security_incident_args_doc}
class const AlertRuleMsSecurityIncidentArgs({
  /// The GUID of the alert rule template which is used to create this Sentinel Scheduled Alert Rule. Changing this forces a new Sentinel MS Security Incident Alert Rule to be created.
  final pulumi.Input<String?>? alertRuleTemplateGuid,

  /// The description of this Sentinel MS Security Incident Alert Rule.
  final pulumi.Input<String?>? description,

  /// The friendly name of this Sentinel MS Security Incident Alert Rule.
  required final pulumi.Input<String> displayName,

  /// Only create incidents when the alert display name doesn't contain text from this list.
  final pulumi.Input<List<String>?>? displayNameExcludeFilters,

  /// Only create incidents when the alert display name contain text from this list, leave empty to apply no filter.
  final pulumi.Input<List<String>?>? displayNameFilters,

  /// Should this Sentinel MS Security Incident Alert Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the Log Analytics Workspace this Sentinel MS Security Incident Alert Rule belongs to. Changing this forces a new Sentinel MS Security Incident Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Sentinel MS Security Incident Alert Rule. Changing this forces a new Sentinel MS Security Incident Alert Rule to be created.
  final pulumi.Input<String?>? name,

  /// The Microsoft Security Service from where the alert will be generated. Possible values are `Azure Active Directory Identity Protection`, `Azure Advanced Threat Protection`, `Azure Security Center`, `Azure Security Center for IoT`, `Microsoft Cloud App Security`, `Microsoft Defender Advanced Threat Protection` and `Office 365 Advanced Threat Protection`.
  required final pulumi.Input<String> productFilter,

  /// Only create incidents from alerts when alert severity level is contained in this list. Possible values are `High`, `Medium`, `Low` and `Informational`.
  ///
  /// &gt; **Note:** At least one of the severity filters need to be set.
  required final pulumi.Input<List<String>> severityFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleTemplateGuid': ?alertRuleTemplateGuid,
      'description': ?description,
      'displayName': displayName,
      'displayNameExcludeFilters': ?displayNameExcludeFilters,
      'displayNameFilters': ?displayNameFilters,
      'enabled': ?enabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'productFilter': productFilter,
      'severityFilters': severityFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleTemplateGuid: pulumi.decodeOptionalInput(
        map['alertRuleTemplateGuid'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      displayNameExcludeFilters: pulumi.decodeOptionalInput(
        map['displayNameExcludeFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayNameFilters: pulumi.decodeOptionalInput(
        map['displayNameFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      productFilter: pulumi.decodeInput(
        map['productFilter'],
        pulumi.decodeString,
      ),
      severityFilters: pulumi.decodeInput(
        map['severityFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
