// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_plan_action.dart';
import 'get_response_plan_incident_template.dart';
import 'get_response_plan_integration.dart';

/// Result data returned by getResponsePlan.
class const GetResponsePlanResult({
  /// (Optional) The actions that the response plan starts at the beginning of an incident.
  final List<GetResponsePlanAction>? actions,
  final String? arn,

  /// The Chatbot chat channel used for collaboration during an incident.
  final List<String>? chatChannels,

  /// The long format of the response plan name. This field can contain spaces.
  final String? displayName,

  /// ARN for the contacts and escalation plans that the response plan engages during an incident.
  final List<String>? engagements,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetResponsePlanIncidentTemplate>? incidentTemplates,

  /// Information about third-party services integrated into the response plan. The following values are supported:
  final List<GetResponsePlanIntegration>? integrations,

  /// The name of the PagerDuty configuration.
  final String? name,
  final String? region,

  /// The tags applied to the response plan.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetResponsePlanAction, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'arn': ?arn,
      'chatChannels': ?chatChannels,
      'displayName': ?displayName,
      'engagements': ?engagements,
      'id': ?id,
      'incidentTemplates': ?switch (incidentTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponsePlanIncidentTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'integrations': ?switch (integrations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponsePlanIntegration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GetResponsePlanAction.fromMap),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      chatChannels: pulumi.decodeOptional(
        map['chatChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      engagements: pulumi.decodeOptional(
        map['engagements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incidentTemplates: pulumi.decodeOptional(
        map['incidentTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponsePlanIncidentTemplate.fromMap,
        ),
      ),
      integrations: pulumi.decodeOptional(
        map['integrations'],
        (value) =>
            pulumi.decodeObjectList(value, GetResponsePlanIntegration.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
