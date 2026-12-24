// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_host_pool_scheduled_agent_update_schedule.dart';

class const GetHostPoolScheduledAgentUpdate({
  /// Are scheduled updates of the AVD agent components (RDAgent, Geneva Monitoring agent, and side-by-side stack) enabled on session hosts.
  required final pulumi.Input<bool> enabled,

  /// A `schedule` block as defined below.
  required final pulumi.Input<List<GetHostPoolScheduledAgentUpdateSchedule>>
  schedules,

  /// The time zone in which the agent update schedule will apply.
  required final pulumi.Input<String> timezone,

  /// Specifies whether scheduled agent updates should be applied based on the timezone of the affected session host.
  required final pulumi.Input<bool> useSessionHostTimezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'schedules':
          pulumi.Input.mapInputValue<
            List<GetHostPoolScheduledAgentUpdateSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetHostPoolScheduledAgentUpdateSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timezone': timezone,
      'useSessionHostTimezone': useSessionHostTimezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetHostPoolScheduledAgentUpdateSchedule.fromMap,
        ),
      ),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
      useSessionHostTimezone: pulumi.decodeInput(
        map['useSessionHostTimezone'],
        pulumi.decodeBool,
      ),
    );
  }
}
