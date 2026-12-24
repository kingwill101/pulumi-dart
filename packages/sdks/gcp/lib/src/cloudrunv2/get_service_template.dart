// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_container.dart';
import 'get_service_template_node_selector.dart';
import 'get_service_template_sandbox.dart';
import 'get_service_template_scaling.dart';
import 'get_service_template_service_mesh.dart';
import 'get_service_template_volume.dart';
import 'get_service_template_vpc_access.dart';
import 'get_service_template_workload_identity_config.dart';

class const GetServiceTemplate({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  ///
  /// Cloud Run API v2 does not support annotations with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system annotations in v1 now have a corresponding field in v2 RevisionTemplate.
  ///
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  required final pulumi.Input<Map<String, String>> annotations,

  /// Holds the containers that define the unit of execution for this Service.
  required final pulumi.Input<List<GetServiceTemplateContainer>> containers,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  required final pulumi.Input<String> encryptionKey,

  /// The sandbox environment to host this Revision. Possible values: ["EXECUTION_ENVIRONMENT_GEN1", "EXECUTION_ENVIRONMENT_GEN2"]
  required final pulumi.Input<String> executionEnvironment,

  /// True if GPU zonal redundancy is disabled on this revision.
  required final pulumi.Input<bool> gpuZonalRedundancyDisabled,

  /// Disables health checking containers during deployment.
  required final pulumi.Input<bool> healthCheckDisabled,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component, environment, state, etc.
  /// For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels.
  ///
  /// Cloud Run API v2 does not support labels with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system labels in v1 now have a corresponding field in v2 RevisionTemplate.
  required final pulumi.Input<Map<String, String>> labels,

  /// Sets the maximum number of requests that each serving instance can receive.
  /// If not specified or 0, defaults to 80 when requested CPU &gt;= 1 and defaults to 1 when requested CPU &lt; 1.
  required final pulumi.Input<int> maxInstanceRequestConcurrency,

  /// Node Selector describes the hardware requirements of the resources.
  required final pulumi.Input<List<GetServiceTemplateNodeSelector>>
  nodeSelectors,

  /// The unique name for the revision. If this field is omitted, it will be automatically generated based on the Service name.
  required final pulumi.Input<String> revision,

  /// Configuration for sandboxes.
  required final pulumi.Input<List<GetServiceTemplateSandbox>> sandboxes,

  /// Scaling settings for this Revision.
  required final pulumi.Input<List<GetServiceTemplateScaling>> scalings,

  /// Email address of the IAM service account associated with the revision of the service. The service account represents the identity of the running revision, and determines what permissions the revision has. If not provided, the revision will use the project's default service account.
  required final pulumi.Input<String> serviceAccount,

  /// Enables Cloud Service Mesh for this Revision.
  required final pulumi.Input<List<GetServiceTemplateServiceMesh>>
  serviceMeshes,

  /// Enables session affinity. For more information, go to https://cloud.google.com/run/docs/configuring/session-affinity
  required final pulumi.Input<bool> sessionAffinity,

  /// Max allowed time for an instance to respond to a request.
  ///
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> timeout,

  /// A list of Volumes to make available to containers.
  required final pulumi.Input<List<GetServiceTemplateVolume>> volumes,

  /// VPC Access configuration to use for this Task. For more information, visit https://cloud.google.com/run/docs/configuring/connecting-vpc.
  required final pulumi.Input<List<GetServiceTemplateVpcAccess>> vpcAccesses,

  /// The Revision's workload identity settings. Used to assign an
  /// [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features) identity to the workload.
  required final pulumi.Input<List<GetServiceTemplateWorkloadIdentityConfig>>
  workloadIdentityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'containers':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKey': encryptionKey,
      'executionEnvironment': executionEnvironment,
      'gpuZonalRedundancyDisabled': gpuZonalRedundancyDisabled,
      'healthCheckDisabled': healthCheckDisabled,
      'labels': labels,
      'maxInstanceRequestConcurrency': maxInstanceRequestConcurrency,
      'nodeSelectors':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateNodeSelector>,
            List<Map<String, dynamic>>
          >(
            nodeSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateNodeSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revision': revision,
      'sandboxes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSandbox>,
            List<Map<String, dynamic>>
          >(
            sandboxes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSandbox,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scalings':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateScaling>,
            List<Map<String, dynamic>>
          >(
            scalings,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateScaling,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': serviceAccount,
      'serviceMeshes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateServiceMesh>,
            List<Map<String, dynamic>>
          >(
            serviceMeshes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateServiceMesh,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionAffinity': sessionAffinity,
      'timeout': timeout,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcAccesses':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVpcAccess>,
            List<Map<String, dynamic>>
          >(
            vpcAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVpcAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadIdentityConfigs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateWorkloadIdentityConfig>,
            List<Map<String, dynamic>>
          >(
            workloadIdentityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateWorkloadIdentityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateContainer.fromMap),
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
      healthCheckDisabled: pulumi.decodeInput(
        map['healthCheckDisabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxInstanceRequestConcurrency: pulumi.decodeInput(
        map['maxInstanceRequestConcurrency'],
        pulumi.decodeInt,
      ),
      nodeSelectors: pulumi.decodeInput(
        map['nodeSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateNodeSelector.fromMap,
        ),
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      sandboxes: pulumi.decodeInput(
        map['sandboxes'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateSandbox.fromMap),
      ),
      scalings: pulumi.decodeInput(
        map['scalings'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateScaling.fromMap),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceMeshes: pulumi.decodeInput(
        map['serviceMeshes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateServiceMesh.fromMap,
        ),
      ),
      sessionAffinity: pulumi.decodeInput(
        map['sessionAffinity'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateVolume.fromMap),
      ),
      vpcAccesses: pulumi.decodeInput(
        map['vpcAccesses'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateVpcAccess.fromMap),
      ),
      workloadIdentityConfigs: pulumi.decodeInput(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateWorkloadIdentityConfig.fromMap,
        ),
      ),
    );
  }
}
