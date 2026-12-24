import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_monitor_action.dart';
import 'cron_trigger.dart';
import 'endpoint_schedule_action.dart';
import 'job_schedule_action.dart';
import 'recurrence_trigger.dart';

/// Base definition of a schedule
class ScheduleProperties {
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

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// [Required] Specifies the trigger details
  final pulumi.Input<dynamic> trigger;

  /// Creates a new [ScheduleProperties].
  /// [action] [Required] Specifies the action of the schedule
  /// [description] The asset description text.
  /// [displayName] Display name of schedule.
  /// [isEnabled] Is the schedule enabled?
  /// [properties] The asset property dictionary.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  /// [trigger] [Required] Specifies the trigger details
  new({
    required this.action,
    this.description,
    this.displayName,
    pulumi.Input<bool?>? isEnabled,
    this.properties,
    this.tags,
    required this.trigger,
  }) : isEnabled = isEnabled ?? pulumi.Input.fromValue(true);

  /// Typed view of [action].
  pulumi.Output<SchedulePropertiesActionUnion> get actionValue =>
      pulumi.decodeUnionInput<SchedulePropertiesActionUnion>(
        action,
        SchedulePropertiesActionUnion.fromValue,
      );

  /// Typed view of [trigger].
  pulumi.Output<SchedulePropertiesTriggerUnion> get triggerValue =>
      pulumi.decodeUnionInput<SchedulePropertiesTriggerUnion>(
        trigger,
        SchedulePropertiesTriggerUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'displayName': ?displayName,
      'isEnabled': ?isEnabled,
      'properties': ?properties,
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trigger: pulumi.decodeInput(map['trigger'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'actionType' wire property.
sealed class SchedulePropertiesActionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SchedulePropertiesActionUnion item => item,
    JobScheduleAction item => SchedulePropertiesActionUnionAsJobScheduleAction(
      item,
    ),
    CreateMonitorAction item =>
      SchedulePropertiesActionUnionAsCreateMonitorAction(item),
    EndpointScheduleAction item =>
      SchedulePropertiesActionUnionAsEndpointScheduleAction(item),
    Map map => pulumi.decodeObject(map, SchedulePropertiesActionUnion.fromMap),
    _ => throw FormatException('Invalid SchedulePropertiesActionUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['actionType']) {
    'CreateJob' => SchedulePropertiesActionUnionAsJobScheduleAction(
      JobScheduleAction.fromMap(map),
    ),
    'CreateMonitor' => SchedulePropertiesActionUnionAsCreateMonitorAction(
      CreateMonitorAction.fromMap(map),
    ),
    'InvokeBatchEndpoint' =>
      SchedulePropertiesActionUnionAsEndpointScheduleAction(
        EndpointScheduleAction.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SchedulePropertiesActionUnion discriminator',
    ),
  };
}

final class const SchedulePropertiesActionUnionAsJobScheduleAction(
  final JobScheduleAction value,
) extends SchedulePropertiesActionUnion {
  @override
  Map<String, dynamic> toMap() => {'actionType': 'CreateJob', ...value.toMap()};
}

final class const SchedulePropertiesActionUnionAsCreateMonitorAction(
  final CreateMonitorAction value,
) extends SchedulePropertiesActionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'CreateMonitor',
    ...value.toMap(),
  };
}

final class const SchedulePropertiesActionUnionAsEndpointScheduleAction(
  final EndpointScheduleAction value,
) extends SchedulePropertiesActionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'InvokeBatchEndpoint',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'triggerType' wire property.
sealed class SchedulePropertiesTriggerUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SchedulePropertiesTriggerUnion item => item,
    CronTrigger item => SchedulePropertiesTriggerUnionAsCronTrigger(item),
    RecurrenceTrigger item => SchedulePropertiesTriggerUnionAsRecurrenceTrigger(
      item,
    ),
    Map map => pulumi.decodeObject(map, SchedulePropertiesTriggerUnion.fromMap),
    _ => throw FormatException('Invalid SchedulePropertiesTriggerUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['triggerType']) {
    'Cron' => SchedulePropertiesTriggerUnionAsCronTrigger(
      CronTrigger.fromMap(map),
    ),
    'Recurrence' => SchedulePropertiesTriggerUnionAsRecurrenceTrigger(
      RecurrenceTrigger.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SchedulePropertiesTriggerUnion discriminator',
    ),
  };
}

final class const SchedulePropertiesTriggerUnionAsCronTrigger(
  final CronTrigger value,
) extends SchedulePropertiesTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {'triggerType': 'Cron', ...value.toMap()};
}

final class const SchedulePropertiesTriggerUnionAsRecurrenceTrigger(
  final RecurrenceTrigger value,
) extends SchedulePropertiesTriggerUnion {
  @override
  Map<String, dynamic> toMap() => {
    'triggerType': 'Recurrence',
    ...value.toMap(),
  };
}
