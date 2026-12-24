// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_pool_scheduled_agent_updates_schedule.dart';

class const HostPoolScheduledAgentUpdates({
  /// Enables or disables scheduled updates of the AVD agent components (RDAgent, Geneva Monitoring agent, and side-by-side stack) on session hosts. If this is enabled then up to two `schedule` blocks must be defined. Default is `false`.
  ///
  /// &gt; **Note:** if `enabled` is set to `true` then at least one and a maximum of two `schedule` blocks must be provided.
  final pulumi.Input<bool?>? enabled,

  /// A `schedule` block as defined below. A maximum of two blocks can be added.
  final pulumi.Input<List<HostPoolScheduledAgentUpdatesSchedule>?>? schedules,

  /// Specifies the time zone in which the agent update schedule will apply, [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/). If `useSessionHostTimezone` is enabled then it will override this setting. Default is `UTC`
  final pulumi.Input<String?>? timezone,

  /// Specifies whether scheduled agent updates should be applied based on the timezone of the affected session host. If configured then this setting overrides `timezone`. Default is `false`.
  final pulumi.Input<bool?>? useSessionHostTimezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostPoolScheduledAgentUpdatesSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  HostPoolScheduledAgentUpdatesSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timezone': ?timezone,
      'useSessionHostTimezone': ?useSessionHostTimezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          HostPoolScheduledAgentUpdatesSchedule.fromMap,
        ),
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
      useSessionHostTimezone: pulumi.decodeOptionalInput(
        map['useSessionHostTimezone'],
        pulumi.decodeBool,
      ),
    );
  }
}
