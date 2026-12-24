import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_monitor_action_response.dart';
import 'cron_trigger_response.dart';
import 'endpoint_schedule_action_response.dart';
import 'job_schedule_action_response.dart';
import 'recurrence_trigger_response.dart';

/// Base definition of a schedule
class SchedulePropertiesResponse {
  /// [Required] Specifies the action of the schedule
  final pulumi.Input<dynamic> action;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Display name of schedule.
  final pulumi.Input<String?>? displayName;

  /// Is the schedule enabled?
  final pulumi.Input<bool?>? isEnabled;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Provisioning state for the schedule.
  final pulumi.Input<String> provisioningState;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// [Required] Specifies the trigger details
  final pulumi.Input<dynamic> trigger;

  /// Creates a new [SchedulePropertiesResponse].
  /// [action] [Required] Specifies the action of the schedule
  /// [description] The asset description text.
  /// [displayName] Display name of schedule.
  /// [isEnabled] Is the schedule enabled?
  /// [properties] The asset property dictionary.
  /// [provisioningState] Provisioning state for the schedule.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  /// [trigger] [Required] Specifies the trigger details
  new({
    required this.action,
    this.description,
    this.displayName,
    pulumi.Input<bool?>? isEnabled,
    this.properties,
    required this.provisioningState,
    this.tags,
    required this.trigger,
  }) : isEnabled = isEnabled ?? pulumi.Input.fromValue(true);

  /// Typed view of [action].
  pulumi.Output<SchedulePropertiesResponseActionUnion> get actionValue =>
      pulumi.decodeUnionInput<SchedulePropertiesResponseActionUnion>(
        action,
        SchedulePropertiesResponseActionUnion.fromValue,
      );

  /// Typed view of [trigger].
  pulumi.Output<SchedulePropertiesResponseTriggerUnion> get triggerValue =>
      pulumi.decodeUnionInput<SchedulePropertiesResponseTriggerUnion>(
        trigger,
        SchedulePropertiesResponseTriggerUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'displayName': ?displayName,
      'isEnabled': ?isEnabled,
      'properties': ?properties,
      'provisioningState': provisioningState,
      'tags': ?tags,
      'trigger': trigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trigger: pulumi.decodeInput(map['trigger'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'actionType' wire property.
sealed class SchedulePropertiesResponseActionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SchedulePropertiesResponseActionUnion item => item,
    JobScheduleActionResponse item =>
      SchedulePropertiesResponseActionUnionAsJobScheduleActionResponse(item),
    CreateMonitorActionResponse item =>
      SchedulePropertiesResponseActionUnionAsCreateMonitorActionResponse(item),
    EndpointScheduleActionResponse item =>
      SchedulePropertiesResponseActionUnionAsEndpointScheduleActionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SchedulePropertiesResponseActionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SchedulePropertiesResponseActionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['actionType']) {
    'CreateJob' =>
      SchedulePropertiesResponseActionUnionAsJobScheduleActionResponse(
        JobScheduleActionResponse.fromMap(map),
      ),
    'CreateMonitor' =>
      SchedulePropertiesResponseActionUnionAsCreateMonitorActionResponse(
        CreateMonitorActionResponse.fromMap(map),
      ),
    'InvokeBatchEndpoint' =>
      SchedulePropertiesResponseActionUnionAsEndpointScheduleActionResponse(
        EndpointScheduleActionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SchedulePropertiesResponseActionUnion discriminator',
    ),
  };
}

final class const SchedulePropertiesResponseActionUnionAsJobScheduleActionResponse(
  final JobScheduleActionResponse value,
) extends SchedulePropertiesResponseActionUnion {
  @override
  Map<String, dynamic> toMap() => {'actionType': 'CreateJob', ...value.toMap()};
}

final class const SchedulePropertiesResponseActionUnionAsCreateMonitorActionResponse(
  final CreateMonitorActionResponse value,
) extends SchedulePropertiesResponseActionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'CreateMonitor',
    ...value.toMap(),
  };
}

final class const SchedulePropertiesResponseActionUnionAsEndpointScheduleActionResponse(
  final EndpointScheduleActionResponse value,
) extends SchedulePropertiesResponseActionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'InvokeBatchEndpoint',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'triggerType' wire property.
sealed class SchedulePropertiesResponseTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SchedulePropertiesResponseTriggerUnion item => item,
    CronTriggerResponse item =>
      SchedulePropertiesResponseTriggerUnionAsCronTriggerResponse(item),
    RecurrenceTriggerResponse item =>
      SchedulePropertiesResponseTriggerUnionAsRecurrenceTriggerResponse(item),
    Map map => pulumi.decodeObject(
      map,
      SchedulePropertiesResponseTriggerUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SchedulePropertiesResponseTriggerUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['triggerType']) {
    'Cron' => SchedulePropertiesResponseTriggerUnionAsCronTriggerResponse(
      CronTriggerResponse.fromMap(map),
    ),
    'Recurrence' =>
      SchedulePropertiesResponseTriggerUnionAsRecurrenceTriggerResponse(
        RecurrenceTriggerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SchedulePropertiesResponseTriggerUnion discriminator',
    ),
  };
}

final class const SchedulePropertiesResponseTriggerUnionAsCronTriggerResponse(
  final CronTriggerResponse value,
) extends SchedulePropertiesResponseTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {'triggerType': 'Cron', ...value.toMap()};
}

final class const SchedulePropertiesResponseTriggerUnionAsRecurrenceTriggerResponse(
  final RecurrenceTriggerResponse value,
) extends SchedulePropertiesResponseTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'triggerType': 'Recurrence',
    ...value.toMap(),
  };
}
