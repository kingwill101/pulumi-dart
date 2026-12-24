// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_agentcore_runtime_environment_filesystem_configuration_efs_access_point.dart';
import 'agentcore_harness_environment_agentcore_runtime_environment_filesystem_configuration_s3_files_access_point.dart';
import 'agentcore_harness_environment_agentcore_runtime_environment_filesystem_configuration_session_storage.dart';

class const AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfiguration({
  /// Amazon EFS access point mounted as shared file storage. See `environment_actual.agentcore_runtime_environment.filesystem_configuration.efs_access_point` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationEfsAccessPoint
    >?
  >?
  efsAccessPoints,

  /// Amazon S3 Files access point mounted as shared file storage. See `environment_actual.agentcore_runtime_environment.filesystem_configuration.s3_files_access_point` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationS3FilesAccessPoint
    >?
  >?
  s3FilesAccessPoints,

  /// Session storage filesystem. See `environment_actual.agentcore_runtime_environment.filesystem_configuration.session_storage` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationSessionStorage
    >?
  >?
  sessionStorages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsAccessPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationEfsAccessPoint
            >,
            List<Map<String, dynamic>>
          >(
            efsAccessPoints,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationEfsAccessPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3FilesAccessPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationS3FilesAccessPoint
            >,
            List<Map<String, dynamic>>
          >(
            s3FilesAccessPoints,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationS3FilesAccessPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionStorages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationSessionStorage
            >,
            List<Map<String, dynamic>>
          >(
            sessionStorages,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationSessionStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsAccessPoints: pulumi.decodeOptionalInput(
        map['efsAccessPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationEfsAccessPoint
              .fromMap,
        ),
      ),
      s3FilesAccessPoints: pulumi.decodeOptionalInput(
        map['s3FilesAccessPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationS3FilesAccessPoint
              .fromMap,
        ),
      ),
      sessionStorages: pulumi.decodeOptionalInput(
        map['sessionStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfigurationSessionStorage
              .fromMap,
        ),
      ),
    );
  }
}
