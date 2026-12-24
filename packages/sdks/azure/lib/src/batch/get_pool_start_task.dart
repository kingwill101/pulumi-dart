// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pool_start_task_container.dart';
import 'get_pool_start_task_resource_file.dart';
import 'get_pool_start_task_user_identity.dart';

class const GetPoolStartTask({
  /// The command line executed by the start task.
  required final pulumi.Input<String> commandLine,

  /// A map of strings (key,value) that represents the environment variables to set in the start task.
  final pulumi.Input<Map<String, String>?>? commonEnvironmentProperties,

  /// The settings for the container under which the start task runs.
  required final pulumi.Input<List<GetPoolStartTaskContainer>> containers,

  /// One or more `resourceFile` blocks that describe the files to be downloaded to a compute node.
  required final pulumi.Input<List<GetPoolStartTaskResourceFile>> resourceFiles,

  /// The number of retry count
  required final pulumi.Input<int> taskRetryMaximum,

  /// A `userIdentity` block that describes the user identity under which the start task runs.
  required final pulumi.Input<List<GetPoolStartTaskUserIdentity>>
  userIdentities,

  /// A flag that indicates if the Batch pool should wait for the start task to be completed.
  required final pulumi.Input<bool> waitForSuccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandLine': commandLine,
      'commonEnvironmentProperties': ?commonEnvironmentProperties,
      'containers':
          pulumi.Input.mapInputValue<
            List<GetPoolStartTaskContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolStartTaskContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceFiles':
          pulumi.Input.mapInputValue<
            List<GetPoolStartTaskResourceFile>,
            List<Map<String, dynamic>>
          >(
            resourceFiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolStartTaskResourceFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskRetryMaximum': taskRetryMaximum,
      'userIdentities':
          pulumi.Input.mapInputValue<
            List<GetPoolStartTaskUserIdentity>,
            List<Map<String, dynamic>>
          >(
            userIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoolStartTaskUserIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitForSuccess': waitForSuccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandLine: pulumi.decodeInput(map['commandLine'], pulumi.decodeString),
      commonEnvironmentProperties: pulumi.decodeOptionalInput(
        map['commonEnvironmentProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, GetPoolStartTaskContainer.fromMap),
      ),
      resourceFiles: pulumi.decodeInput(
        map['resourceFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolStartTaskResourceFile.fromMap,
        ),
      ),
      taskRetryMaximum: pulumi.decodeInput(
        map['taskRetryMaximum'],
        pulumi.decodeInt,
      ),
      userIdentities: pulumi.decodeInput(
        map['userIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoolStartTaskUserIdentity.fromMap,
        ),
      ),
      waitForSuccess: pulumi.decodeInput(
        map['waitForSuccess'],
        pulumi.decodeBool,
      ),
    );
  }
}
