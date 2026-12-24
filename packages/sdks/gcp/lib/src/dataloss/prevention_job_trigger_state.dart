// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job.dart';
import 'prevention_job_trigger_trigger.dart';

/// Input properties used for looking up and filtering PreventionJobTrigger resources.
class const PreventionJobTriggerState({
  /// The creation timestamp of an inspectTemplate. Set by the server.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A description of the job trigger.
  final pulumi.Input<String?>? description,

  /// User set display name of the job trigger.
  final pulumi.Input<String?>? displayName,

  /// Controls what and how to inspect for findings.
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJob?>? inspectJob,

  /// The timestamp of the last time this trigger executed.
  final pulumi.Input<String?>? lastRunTime,

  /// The resource name of the job trigger. Set by the server.
  final pulumi.Input<String?>? name,

  /// The parent of the trigger, either in the format `projects/{{project}}`
  /// or `projects/{{project}}/locations/{{location}}`
  final pulumi.Input<String?>? parent,

  /// Whether the trigger is currently active.
  /// Default value is `HEALTHY`.
  /// Possible values are: `PAUSED`, `HEALTHY`, `CANCELLED`.
  final pulumi.Input<String?>? status,

  /// The trigger id can contain uppercase and lowercase letters, numbers, and hyphens;
  /// that is, it must match the regular expression: [a-zA-Z\d-_]+.
  /// The maximum length is 100 characters. Can be empty to allow the system to generate one.
  final pulumi.Input<String?>? triggerId,

  /// What event needs to occur for a new job to be started.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionJobTriggerTrigger>?>? triggers,

  /// The last update timestamp of an inspectTemplate. Set by the server.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'inspectJob':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJob,
            Map<String, dynamic>
          >(inspectJob, (value) => value.toMap()),
      'lastRunTime': ?lastRunTime,
      'name': ?name,
      'parent': ?parent,
      'status': ?status,
      'triggerId': ?triggerId,
      'triggers':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inspectJob: pulumi.decodeOptionalObjectInput(
        map['inspectJob'],
        PreventionJobTriggerInspectJob.fromMap,
      ),
      lastRunTime: pulumi.decodeOptionalInput(
        map['lastRunTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      triggerId: pulumi.decodeOptionalInput(
        map['triggerId'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) =>
            pulumi.decodeObjectList(value, PreventionJobTriggerTrigger.fromMap),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
