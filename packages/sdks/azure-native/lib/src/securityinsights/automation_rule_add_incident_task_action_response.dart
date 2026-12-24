// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'add_incident_task_action_properties_response.dart';

/// Describes an automation rule action to add a task to an incident
class const AutomationRuleAddIncidentTaskActionResponse({
  /// Describes an automation rule action to add a task to an incident.
  final pulumi.Input<AddIncidentTaskActionPropertiesResponse?>?
  actionConfiguration,

  /// The type of the automation rule action.
  /// Expected value is 'AddIncidentTask'.
  required final pulumi.Input<String> actionType,
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AddIncidentTaskActionPropertiesResponse,
            Map<String, dynamic>
          >(actionConfiguration, (value) => value.toMap()),
      'actionType': actionType,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionConfiguration: pulumi.decodeOptionalObjectInput(
        map['actionConfiguration'],
        AddIncidentTaskActionPropertiesResponse.fromMap,
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
