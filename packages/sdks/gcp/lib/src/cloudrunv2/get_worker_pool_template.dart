// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container.dart';
import 'get_worker_pool_template_node_selector.dart';
import 'get_worker_pool_template_sandbox.dart';
import 'get_worker_pool_template_volume.dart';
import 'get_worker_pool_template_vpc_access.dart';

class const GetWorkerPoolTemplate({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  ///
  /// Cloud Run API v2 does not support annotations with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system annotations in v1 now have a corresponding field in v2 WorkerPoolRevisionTemplate.
  ///
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  required final pulumi.Input<Map<String, String>> annotations,

  /// Arbitrary identifier for the API client.
  required final pulumi.Input<String> client,

  /// Arbitrary version identifier for the API client.
  required final pulumi.Input<String> clientVersion,

  /// Holds the containers that define the unit of execution for this WorkerPool.
  required final pulumi.Input<List<GetWorkerPoolTemplateContainer>> containers,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  required final pulumi.Input<String> encryptionKey,

  /// The action to take if the encryption key is revoked. Possible values: ["PREVENT_NEW", "SHUTDOWN"]
  required final pulumi.Input<String> encryptionKeyRevocationAction,

  /// If encryptionKeyRevocationAction is SHUTDOWN, the duration before shutting down all instances. The minimum increment is 1 hour.
  ///
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  required final pulumi.Input<String> encryptionKeyShutdownDuration,

  /// True if GPU zonal redundancy is disabled on this revision.
  required final pulumi.Input<bool> gpuZonalRedundancyDisabled,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component, environment, state, etc.
  /// For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels.
  ///
  /// Cloud Run API v2 does not support labels with 'run.googleapis.com', 'cloud.googleapis.com', 'serving.knative.dev', or 'autoscaling.knative.dev' namespaces, and they will be rejected.
  /// All system labels in v1 now have a corresponding field in v2 WorkerPoolRevisionTemplate.
  required final pulumi.Input<Map<String, String>> labels,

  /// Node Selector describes the hardware requirements of the resources.
  required final pulumi.Input<List<GetWorkerPoolTemplateNodeSelector>>
  nodeSelectors,

  /// The unique name for the revision. If this field is omitted, it will be automatically generated based on the WorkerPool name.
  required final pulumi.Input<String> revision,

  /// Configuration for sandboxes.
  required final pulumi.Input<List<GetWorkerPoolTemplateSandbox>> sandboxes,

  /// Email address of the IAM service account associated with the revision of the WorkerPool. The service account represents the identity of the running revision, and determines what permissions the revision has. If not provided, the revision will use the project's default service account.
  required final pulumi.Input<String> serviceAccount,

  /// A list of Volumes to make available to containers.
  required final pulumi.Input<List<GetWorkerPoolTemplateVolume>> volumes,

  /// VPC Access configuration to use for this Revision. For more information, visit https://cloud.google.com/run/docs/configuring/connecting-vpc.
  required final pulumi.Input<List<GetWorkerPoolTemplateVpcAccess>> vpcAccesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': annotations,
      'client': client,
      'clientVersion': clientVersion,
      'containers':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionKey': encryptionKey,
      'encryptionKeyRevocationAction': encryptionKeyRevocationAction,
      'encryptionKeyShutdownDuration': encryptionKeyShutdownDuration,
      'gpuZonalRedundancyDisabled': gpuZonalRedundancyDisabled,
      'labels': labels,
      'nodeSelectors':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateNodeSelector>,
            List<Map<String, dynamic>>
          >(
            nodeSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateNodeSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'revision': revision,
      'sandboxes':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateSandbox>,
            List<Map<String, dynamic>>
          >(
            sandboxes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateSandbox,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccount': serviceAccount,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcAccesses':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVpcAccess>,
            List<Map<String, dynamic>>
          >(
            vpcAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVpcAccess,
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
      client: pulumi.decodeInput(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeInput(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainer.fromMap,
        ),
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      encryptionKeyRevocationAction: pulumi.decodeInput(
        map['encryptionKeyRevocationAction'],
        pulumi.decodeString,
      ),
      encryptionKeyShutdownDuration: pulumi.decodeInput(
        map['encryptionKeyShutdownDuration'],
        pulumi.decodeString,
      ),
      gpuZonalRedundancyDisabled: pulumi.decodeInput(
        map['gpuZonalRedundancyDisabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      nodeSelectors: pulumi.decodeInput(
        map['nodeSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateNodeSelector.fromMap,
        ),
      ),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeString),
      sandboxes: pulumi.decodeInput(
        map['sandboxes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateSandbox.fromMap,
        ),
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkerPoolTemplateVolume.fromMap),
      ),
      vpcAccesses: pulumi.decodeInput(
        map['vpcAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateVpcAccess.fromMap,
        ),
      ),
    );
  }
}
