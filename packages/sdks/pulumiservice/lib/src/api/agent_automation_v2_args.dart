// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_agent_automation_v2_args_doc}
/// The set of arguments for AgentAutomationV2.
/// {@endtemplate}
/// {@macro pulumi_api_agent_automation_v2_args_doc}
class const AgentAutomationV2Args({
  /// The automation identifier
  final pulumi.Input<String?>? automationID,
  required final pulumi.Input<String> kind,

  /// A human-readable name for the automation.
  required final pulumi.Input<String> name,

  /// The destinations that receive notifications about automation runs.
  final pulumi.Input<List<dynamic>?>? notificationTargets,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// A standard five-field cron expression in UTC that controls when the automation runs. The minimum interval between consecutive runs must be at least 10 minutes; tighter schedules are rejected.
  final pulumi.Input<String?>? scheduleCron,

  /// The task configuration that should be used whenever the automation runs. This includes the prompt, attached entities, and task execution settings such as plan mode, approval mode, permission mode, tool execution mode, and enabled integrations. Each automation run creates a fresh task from this definition.
  required final pulumi.Input<dynamic> task,

  /// The event source and shared configuration for this triggered automation.
  final pulumi.Input<dynamic>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationID': ?automationID,
      'kind': kind,
      'name': name,
      'notificationTargets': ?notificationTargets,
      'orgName': orgName,
      'scheduleCron': ?scheduleCron,
      'task': task,
      'trigger': ?trigger,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationID: pulumi.decodeOptionalInput(
        map['automationID'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notificationTargets: pulumi.decodeOptionalInput(
        map['notificationTargets'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      scheduleCron: pulumi.decodeOptionalInput(
        map['scheduleCron'],
        pulumi.decodeString,
      ),
      task: pulumi.decodeInput(map['task'], (value) => value),
      trigger: pulumi.decodeOptionalInput(map['trigger'], (value) => value),
    );
  }
}
