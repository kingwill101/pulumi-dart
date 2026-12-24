// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_plan_action.dart';
import 'response_plan_incident_template.dart';
import 'response_plan_integration.dart';

/// Input properties used for looking up and filtering ResponsePlan resources.
class const ResponsePlanState({
  /// The actions that the response plan starts at the beginning of an incident.
  final pulumi.Input<ResponsePlanAction?>? action,

  /// The ARN of the response plan.
  final pulumi.Input<String?>? arn,

  /// The Chatbot chat channel used for collaboration during an incident.
  final pulumi.Input<List<String>?>? chatChannels,

  /// The long format of the response plan name. This field can contain spaces.
  final pulumi.Input<String?>? displayName,

  /// ARN for the contacts and escalation plans that the response plan engages during an incident.
  final pulumi.Input<List<String>?>? engagements,

  /// The `incidentTemplate` configuration block is required and supports the following arguments:
  final pulumi.Input<ResponsePlanIncidentTemplate?>? incidentTemplate,

  /// Information about third-party services integrated into the response plan. The following values are supported:
  final pulumi.Input<ResponsePlanIntegration?>? integration,

  /// The name of the response plan.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The tags applied to the response plan.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePlanAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'arn': ?arn,
      'chatChannels': ?chatChannels,
      'displayName': ?displayName,
      'engagements': ?engagements,
      'incidentTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePlanIncidentTemplate,
            Map<String, dynamic>
          >(incidentTemplate, (value) => value.toMap()),
      'integration':
          ?pulumi.Input.mapOptionalInputValue<
            ResponsePlanIntegration,
            Map<String, dynamic>
          >(integration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        ResponsePlanAction.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      chatChannels: pulumi.decodeOptionalInput(
        map['chatChannels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      engagements: pulumi.decodeOptionalInput(
        map['engagements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      incidentTemplate: pulumi.decodeOptionalObjectInput(
        map['incidentTemplate'],
        ResponsePlanIncidentTemplate.fromMap,
      ),
      integration: pulumi.decodeOptionalObjectInput(
        map['integration'],
        ResponsePlanIntegration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
