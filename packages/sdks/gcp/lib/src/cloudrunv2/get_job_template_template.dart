// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_container.dart';
import 'get_job_template_template_node_selector.dart';
import 'get_job_template_template_sandbox.dart';
import 'get_job_template_template_volume.dart';
import 'get_job_template_template_vpc_access.dart';
import 'get_job_template_template_workload_identity_config.dart';

class const GetJobTemplateTemplate({
  /// Holds the single container that defines the unit of execution for this task.
  required final pulumi.Input<List<GetJobTemplateTemplateContainer>> containers,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  required final pulumi.Input<String> encryptionKey,

  /// The execution environment being used to host this Task. Possible values: ["EXECUTION_ENVIRONMENT_GEN1", "EXECUTION_ENVIRONMENT_GEN2"]
  required final pulumi.Input<String> executionEnvironment,

  /// True if GPU zonal redundancy is disabled on this execution.
  required final pulumi.Input<bool> gpuZonalRedundancyDisabled,

  /// Number of retries allowed per Task, before marking this Task failed. Defaults to 3. Minimum value is 0.
  required final pulumi.Input<int> maxRetries,

  /// Node Selector describes the hardware requirements of the resources.
  required final pulumi.Input<List<GetJobTemplateTemplateNodeSelector>>
  nodeSelectors,

  /// Configuration for sandboxes.
  required final pulumi.Input<List<GetJobTemplateTemplateSandbox>> sandboxes,

  /// Email address of the IAM service account associated with the Task of a Job. The service account represents the identity of the running task, and determines what permissions the task has. If not provided, the task will use the project's default service account.
  required final pulumi.Input<String> serviceAccount,

  /// Max allowed time duration the Task may be active before the system will actively try to mark it failed and kill associated containers. This applies per attempt of a task, meaning each retry can run for the full timeout.
  ///
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> timeout,

  /// A list of Volumes to make available to containers.
  required final pulumi.Input<List<GetJobTemplateTemplateVolume>> volumes,

  /// VPC Access configuration to use for this Task. For more information, visit https://cloud.google.com/run/docs/configuring/connecting-vpc.
  required final pulumi.Input<List<GetJobTemplateTemplateVpcAccess>>
  vpcAccesses,

  /// The Task's workload identity settings. Used to assign an
  /// [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features) identity to the workload.
  required final pulumi.Input<
    List<GetJobTemplateTemplateWorkloadIdentityConfig>
  >
  workloadIdentityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKey': encryptionKey,
      'executionEnvironment': executionEnvironment,
      'gpuZonalRedundancyDisabled': gpuZonalRedundancyDisabled,
      'maxRetries': maxRetries,
      'nodeSelectors':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateNodeSelector>,
            List<Map<String, dynamic>>
          >(
            nodeSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateNodeSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandboxes':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateSandbox>,
            List<Map<String, dynamic>>
          >(
            sandboxes,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateSandbox,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': serviceAccount,
      'timeout': timeout,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcAccesses':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVpcAccess>,
            List<Map<String, dynamic>>
          >(
            vpcAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVpcAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadIdentityConfigs':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateWorkloadIdentityConfig>,
            List<Map<String, dynamic>>
          >(
            workloadIdentityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateWorkloadIdentityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateContainer.fromMap,
        ),
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      executionEnvironment: pulumi.decodeInput(
        map['executionEnvironment'],
        pulumi.decodeString,
      ),
      gpuZonalRedundancyDisabled: pulumi.decodeInput(
        map['gpuZonalRedundancyDisabled'],
        pulumi.decodeBool,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      nodeSelectors: pulumi.decodeInput(
        map['nodeSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateNodeSelector.fromMap,
        ),
      ),
      sandboxes: pulumi.decodeInput(
        map['sandboxes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateSandbox.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolume.fromMap,
        ),
      ),
      vpcAccesses: pulumi.decodeInput(
        map['vpcAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVpcAccess.fromMap,
        ),
      ),
      workloadIdentityConfigs: pulumi.decodeInput(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateWorkloadIdentityConfig.fromMap,
        ),
      ),
    );
  }
}
