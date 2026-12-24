// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_action.dart';
import 'trigger_event_batching_condition.dart';
import 'trigger_predicate.dart';

/// {@template pulumi_glue_trigger_trigger_args_doc}
/// The set of arguments for Trigger.
/// {@endtemplate}
/// {@macro pulumi_glue_trigger_trigger_args_doc}
class const TriggerArgs({
  /// List of actions initiated by this trigger when it fires. See `actions` below.
  required final pulumi.Input<List<TriggerAction>> actions,

  /// Description of the new trigger.
  final pulumi.Input<String?>? description,

  /// Start the trigger. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Batch condition that must be met (specified number of events received or batch time window expired) before EventBridge event trigger fires. See `eventBatchingCondition`.
  final pulumi.Input<List<TriggerEventBatchingCondition>?>?
  eventBatchingConditions,

  /// Name of the trigger.
  final pulumi.Input<String?>? name,

  /// Predicate to specify when the new trigger should fire. Required when trigger type is `CONDITIONAL`. See `predicate` below.
  final pulumi.Input<TriggerPredicate?>? predicate,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Cron expression used to specify the schedule. [Time-Based Schedules for Jobs and Crawlers](https://docs.aws.amazon.com/glue/latest/dg/monitor-data-warehouse-schedule.html)
  final pulumi.Input<String?>? schedule,

  /// Set to true to start `SCHEDULED` and `CONDITIONAL` triggers when created. True is not supported for `ON_DEMAND` triggers.
  final pulumi.Input<bool?>? startOnCreation,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of trigger. Valid values are `CONDITIONAL`, `EVENT`, `ON_DEMAND`, and `SCHEDULED`.
  required final pulumi.Input<String> type,

  /// Workflow to which the trigger should be associated to. Every workflow graph (DAG) needs a starting trigger (`ON_DEMAND` or `SCHEDULED` type) and can contain multiple additional `CONDITIONAL` triggers.
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<TriggerAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<TriggerAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'enabled': ?enabled,
      'eventBatchingConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerEventBatchingCondition>,
            List<Map<String, dynamic>>
          >(
            eventBatchingConditions,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerEventBatchingCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'predicate':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerPredicate,
            Map<String, dynamic>
          >(predicate, (value) => value.toMap()),
      'region': ?region,
      'schedule': ?schedule,
      'startOnCreation': ?startOnCreation,
      'tags': ?tags,
      'type': type,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, TriggerAction.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      eventBatchingConditions: pulumi.decodeOptionalInput(
        map['eventBatchingConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerEventBatchingCondition.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      predicate: pulumi.decodeOptionalObjectInput(
        map['predicate'],
        TriggerPredicate.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      startOnCreation: pulumi.decodeOptionalInput(
        map['startOnCreation'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
