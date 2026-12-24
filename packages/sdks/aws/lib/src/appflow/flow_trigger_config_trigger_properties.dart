// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_trigger_config_trigger_properties_scheduled.dart';

class const FlowTriggerConfigTriggerProperties({
  /// Configuration details of a schedule-triggered flow. See the `trigger_config.trigger_properties.scheduled` Block for details.
  final pulumi.Input<FlowTriggerConfigTriggerPropertiesScheduled?>? scheduled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduled':
          ?pulumi.Input.mapOptionalInputValue<
            FlowTriggerConfigTriggerPropertiesScheduled,
            Map<String, dynamic>
          >(scheduled, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduled: pulumi.decodeOptionalObjectInput(
        map['scheduled'],
        FlowTriggerConfigTriggerPropertiesScheduled.fromMap,
      ),
    );
  }
}
