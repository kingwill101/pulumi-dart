// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'incident_properties_action_response.dart';

/// Describes an automation rule action to modify an object's properties
class const AutomationRuleModifyPropertiesActionResponse({
  final pulumi.Input<IncidentPropertiesActionResponse?>? actionConfiguration,

  /// The type of the automation rule action.
  /// Expected value is 'ModifyProperties'.
  required final pulumi.Input<String> actionType,
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentPropertiesActionResponse,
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
        IncidentPropertiesActionResponse.fromMap,
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
