// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_alert_rule_template_nrt_template.dart';
import 'get_alert_rule_template_scheduled_template.dart';
import 'get_alert_rule_template_security_incident_template.dart';

/// Result data returned by getAlertRuleTemplate.
class const GetAlertRuleTemplateResult({
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? logAnalyticsWorkspaceId,
  final String? name,

  /// A `nrtTemplate` block as defined below. This only applies to Sentinel NRT Alert Rule Template.
  final List<GetAlertRuleTemplateNrtTemplate>? nrtTemplates,

  /// A `scheduledTemplate` block as defined below. This only applies to Sentinel Scheduled Alert Rule Template.
  final List<GetAlertRuleTemplateScheduledTemplate>? scheduledTemplates,

  /// A `securityIncidentTemplate` block as defined below. This only applies to Sentinel MS Security Incident Alert Rule Template.
  final List<GetAlertRuleTemplateSecurityIncidentTemplate>?
  securityIncidentTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'name': ?name,
      'nrtTemplates': ?switch (nrtTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleTemplateNrtTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scheduledTemplates': ?switch (scheduledTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleTemplateScheduledTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityIncidentTemplates': ?switch (securityIncidentTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAlertRuleTemplateSecurityIncidentTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logAnalyticsWorkspaceId: pulumi.decodeOptional(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nrtTemplates: pulumi.decodeOptional(
        map['nrtTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleTemplateNrtTemplate.fromMap,
        ),
      ),
      scheduledTemplates: pulumi.decodeOptional(
        map['scheduledTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleTemplateScheduledTemplate.fromMap,
        ),
      ),
      securityIncidentTemplates: pulumi.decodeOptional(
        map['securityIncidentTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAlertRuleTemplateSecurityIncidentTemplate.fromMap,
        ),
      ),
    );
  }
}
