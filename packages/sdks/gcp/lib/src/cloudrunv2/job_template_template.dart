// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_container.dart';
import 'job_template_template_node_selector.dart';
import 'job_template_template_sandboxes.dart';
import 'job_template_template_volume.dart';
import 'job_template_template_vpc_access.dart';
import 'job_template_template_workload_identity_config.dart';

class const JobTemplateTemplate({
  /// Holds the single container that defines the unit of execution for this task.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateContainer>?>? containers,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  final pulumi.Input<String?>? encryptionKey,

  /// The execution environment being used to host this Task.
  /// Possible values are: `EXECUTION_ENVIRONMENT_GEN1`, `EXECUTION_ENVIRONMENT_GEN2`.
  final pulumi.Input<String?>? executionEnvironment,

  /// True if GPU zonal redundancy is disabled on this execution.
  final pulumi.Input<bool?>? gpuZonalRedundancyDisabled,

  /// Number of retries allowed per Task, before marking this Task failed. Defaults to 3. Minimum value is 0.
  final pulumi.Input<int?>? maxRetries,

  /// Node Selector describes the hardware requirements of the resources.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateNodeSelector?>? nodeSelector,

  /// Configuration for sandboxes.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateSandboxes?>? sandboxes,

  /// Email address of the IAM service account associated with the Task of a Job. The service account represents the identity of the running task, and determines what permissions the task has. If not provided, the task will use the project's default service account.
  final pulumi.Input<String?>? serviceAccount,

  /// Max allowed time duration the Task may be active before the system will actively try to mark it failed and kill associated containers. This applies per attempt of a task, meaning each retry can run for the full timeout.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? timeout,

  /// A list of Volumes to make available to containers.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateVolume>?>? volumes,

  /// VPC Access configuration to use for this Task. For more information, visit https://cloud.google.com/run/docs/configuring/connecting-vpc.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVpcAccess?>? vpcAccess,

  /// (Optional, Beta)
  /// The Task's workload identity settings. Used to assign an
  /// [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features) identity to the workload.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateWorkloadIdentityConfig?>?
  workloadIdentityConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKey': ?encryptionKey,
      'executionEnvironment': ?executionEnvironment,
      'gpuZonalRedundancyDisabled': ?gpuZonalRedundancyDisabled,
      'maxRetries': ?maxRetries,
      'nodeSelector':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateNodeSelector,
            Map<String, dynamic>
          >(nodeSelector, (value) => value.toMap()),
      'sandboxes':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateSandboxes,
            Map<String, dynamic>
          >(sandboxes, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'timeout': ?timeout,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcAccess':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVpcAccess,
            Map<String, dynamic>
          >(vpcAccess, (value) => value.toMap()),
      'workloadIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateWorkloadIdentityConfig,
            Map<String, dynamic>
          >(workloadIdentityConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateContainer.fromMap,
        ),
      ),
      encryptionKey: pulumi.decodeOptionalInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      executionEnvironment: pulumi.decodeOptionalInput(
        map['executionEnvironment'],
        pulumi.decodeString,
      ),
      gpuZonalRedundancyDisabled: pulumi.decodeOptionalInput(
        map['gpuZonalRedundancyDisabled'],
        pulumi.decodeBool,
      ),
      maxRetries: pulumi.decodeOptionalInput(
        map['maxRetries'],
        pulumi.decodeInt,
      ),
      nodeSelector: pulumi.decodeOptionalObjectInput(
        map['nodeSelector'],
        JobTemplateTemplateNodeSelector.fromMap,
      ),
      sandboxes: pulumi.decodeOptionalObjectInput(
        map['sandboxes'],
        JobTemplateTemplateSandboxes.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, JobTemplateTemplateVolume.fromMap),
      ),
      vpcAccess: pulumi.decodeOptionalObjectInput(
        map['vpcAccess'],
        JobTemplateTemplateVpcAccess.fromMap,
      ),
      workloadIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['workloadIdentityConfig'],
        JobTemplateTemplateWorkloadIdentityConfig.fromMap,
      ),
    );
  }
}
