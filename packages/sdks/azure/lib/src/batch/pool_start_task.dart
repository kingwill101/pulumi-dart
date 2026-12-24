// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_start_task_container.dart';
import 'pool_start_task_resource_file.dart';
import 'pool_start_task_user_identity.dart';

class const PoolStartTask({
  /// The command line executed by the start task.
  required final pulumi.Input<String> commandLine,

  /// A map of strings (key,value) that represents the environment variables to set in the start task.
  final pulumi.Input<Map<String, String>?>? commonEnvironmentProperties,

  /// A `container` block is the settings for the container under which the start task runs as defined below. When this is specified, all directories recursively below the `AZ_BATCH_NODE_ROOT_DIR` (the root of Azure Batch directories on the node) are mapped into the container, all task environment variables are mapped into the container, and the task command line is executed in the container.
  final pulumi.Input<List<PoolStartTaskContainer>?>? containers,

  /// One or more `resourceFile` blocks that describe the files to be downloaded to a compute node as defined below.
  final pulumi.Input<List<PoolStartTaskResourceFile>?>? resourceFiles,

  /// The number of retry count. If this is set to `0`, the Batch service does not retry Tasks. If this is set to `-1`, the Batch service retries Batch Tasks without limit.
  final pulumi.Input<int?>? taskRetryMaximum,

  /// A `userIdentity` block that describes the user identity under which the start task runs as defined below.
  required final pulumi.Input<PoolStartTaskUserIdentity> userIdentity,

  /// A flag that indicates if the Batch pool should wait for the start task to be completed. Default to `false`.
  final pulumi.Input<bool?>? waitForSuccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commandLine': commandLine,
      'commonEnvironmentProperties': ?commonEnvironmentProperties,
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolStartTaskContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  PoolStartTaskContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<PoolStartTaskResourceFile>,
            List<Map<String, dynamic>>
          >(
            resourceFiles,
            (value) =>
                pulumi.Input.encodeList<
                  PoolStartTaskResourceFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskRetryMaximum': ?taskRetryMaximum,
      'userIdentity':
          pulumi.Input.mapInputValue<
            PoolStartTaskUserIdentity,
            Map<String, dynamic>
          >(userIdentity, (value) => value.toMap()),
      'waitForSuccess': ?waitForSuccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commandLine: pulumi.decodeInput(map['commandLine'], pulumi.decodeString),
      commonEnvironmentProperties: pulumi.decodeOptionalInput(
        map['commonEnvironmentProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, PoolStartTaskContainer.fromMap),
      ),
      resourceFiles: pulumi.decodeOptionalInput(
        map['resourceFiles'],
        (value) =>
            pulumi.decodeObjectList(value, PoolStartTaskResourceFile.fromMap),
      ),
      taskRetryMaximum: pulumi.decodeOptionalInput(
        map['taskRetryMaximum'],
        pulumi.decodeInt,
      ),
      userIdentity: pulumi.decodeObjectInput(
        map['userIdentity'],
        PoolStartTaskUserIdentity.fromMap,
      ),
      waitForSuccess: pulumi.decodeOptionalInput(
        map['waitForSuccess'],
        pulumi.decodeBool,
      ),
    );
  }
}
