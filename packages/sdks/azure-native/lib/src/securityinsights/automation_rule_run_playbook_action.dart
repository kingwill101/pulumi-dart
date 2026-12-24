// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'playbook_action_properties.dart';

/// Describes an automation rule action to run a playbook
class const AutomationRuleRunPlaybookAction({
  final pulumi.Input<PlaybookActionProperties?>? actionConfiguration,

  /// The type of the automation rule action.
  /// Expected value is 'RunPlaybook'.
  required final pulumi.Input<String> actionType,
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PlaybookActionProperties,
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
        PlaybookActionProperties.fromMap,
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
