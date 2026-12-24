// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_plan_incident_template_notification_target.dart';

class const GetResponsePlanIncidentTemplate({
  /// A string used to stop Incident Manager from creating multiple incident records for the same incident.
  required final pulumi.Input<String> dedupeString,

  /// The impact value of a generated incident. The following values are supported:
  required final pulumi.Input<int> impact,

  /// The tags assigned to an incident template. When an incident starts, Incident Manager assigns the tags specified in the template to the incident.
  required final pulumi.Input<Map<String, String>> incidentTags,

  /// The Amazon Simple Notification Service (Amazon SNS) targets that this incident notifies when it is updated. The `notificationTarget` configuration block supports the following argument:
  required final pulumi.Input<
    List<GetResponsePlanIncidentTemplateNotificationTarget>
  >
  notificationTargets,

  /// The summary of an incident.
  required final pulumi.Input<String> summary,

  /// The title of a generated incident.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedupeString': dedupeString,
      'impact': impact,
      'incidentTags': incidentTags,
      'notificationTargets':
          pulumi.Input.mapInputValue<
            List<GetResponsePlanIncidentTemplateNotificationTarget>,
            List<Map<String, dynamic>>
          >(
            notificationTargets,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponsePlanIncidentTemplateNotificationTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'summary': summary,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedupeString: pulumi.decodeInput(
        map['dedupeString'],
        pulumi.decodeString,
      ),
      impact: pulumi.decodeInput(map['impact'], pulumi.decodeInt),
      incidentTags: pulumi.decodeInput(
        map['incidentTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      notificationTargets: pulumi.decodeInput(
        map['notificationTargets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponsePlanIncidentTemplateNotificationTarget.fromMap,
        ),
      ),
      summary: pulumi.decodeInput(map['summary'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
