// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_task_definition_container_definition.dart';
import 'daemon_task_definition_volume.dart';

/// Input properties used for looking up and filtering DaemonTaskDefinition resources.
class const DaemonTaskDefinitionState({
  /// Full ARN of the Daemon Task Definition (including both `family` and `revision`).
  final pulumi.Input<String?>? arn,

  /// One or more container definition blocks. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinition>?>?
  containerDefinitions,

  /// Number of CPU units used by the task.
  final pulumi.Input<String?>? cpu,

  /// ARN of the task execution role that the Amazon ECS container agent and the Docker daemon can assume.
  final pulumi.Input<String?>? executionRoleArn,

  /// Unique name for your daemon task definition.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? family,

  /// Amount (in MiB) of memory used by the task.
  final pulumi.Input<String?>? memory,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Revision of the task in a particular family.
  final pulumi.Input<int?>? revision,

  /// Status of the daemon task definition.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of IAM role that allows your Amazon ECS container task to make calls to other AWS services.
  final pulumi.Input<String?>? taskRoleArn,

  /// Repeatable configuration block for volumes that containers in your task may use. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'containerDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinition>,
            List<Map<String, dynamic>>
          >(
            containerDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpu': ?cpu,
      'executionRoleArn': ?executionRoleArn,
      'family': ?family,
      'memory': ?memory,
      'region': ?region,
      'revision': ?revision,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taskRoleArn': ?taskRoleArn,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      containerDefinitions: pulumi.decodeOptionalInput(
        map['containerDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinition.fromMap,
        ),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskRoleArn: pulumi.decodeOptionalInput(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, DaemonTaskDefinitionVolume.fromMap),
      ),
    );
  }
}
