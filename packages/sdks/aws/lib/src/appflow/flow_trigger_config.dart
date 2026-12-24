// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_trigger_config_trigger_properties.dart';

class const FlowTriggerConfig({
  /// Configuration details of a schedule-triggered flow as defined by the user. Currently, these settings only apply to the `Scheduled` trigger type. See the `trigger_config.trigger_properties` Block for details.
  final pulumi.Input<FlowTriggerConfigTriggerProperties?>? triggerProperties,

  /// Type of flow trigger. Valid values are `Scheduled`, `Event`, and `OnDemand`.
  required final pulumi.Input<String> triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'triggerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FlowTriggerConfigTriggerProperties,
            Map<String, dynamic>
          >(triggerProperties, (value) => value.toMap()),
      'triggerType': triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      triggerProperties: pulumi.decodeOptionalObjectInput(
        map['triggerProperties'],
        FlowTriggerConfigTriggerProperties.fromMap,
      ),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
    );
  }
}
