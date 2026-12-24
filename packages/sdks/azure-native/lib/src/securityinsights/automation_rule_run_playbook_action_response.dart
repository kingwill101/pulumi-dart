// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'playbook_action_properties_response.dart';

/// Describes an automation rule action to run a playbook
class const AutomationRuleRunPlaybookActionResponse({
  final pulumi.Input<PlaybookActionPropertiesResponse?>? actionConfiguration,

  /// The type of the automation rule action.
  /// Expected value is 'RunPlaybook'.
  required final pulumi.Input<String> actionType,
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PlaybookActionPropertiesResponse,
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
        PlaybookActionPropertiesResponse.fromMap,
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
