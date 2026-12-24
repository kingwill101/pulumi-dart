// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_compute_resource.dart';
import 'cluster_network_resource.dart';
import 'cluster_orchestrator.dart';
import 'cluster_storage_resource.dart';

/// {@template pulumi_hypercomputecluster_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_hypercomputecluster_cluster_cluster_args_doc}
class const ClusterArgs({
  /// ID of the cluster to create. Must start with a lowercase letter,
  /// use only lowercase letters and numbers, and be at most 10 characters long.
  required final pulumi.Input<String> clusterId,

  /// Compute resources available to the cluster. Keys specify the ID of the
  /// compute resource by which it can be referenced elsewhere, and must conform
  /// to [RFC-1034](https://datatracker.ietf.org/doc/html/rfc1034) (lower-case,
  /// alphanumeric, and at most 63 characters).
  /// Structure is documented below.
  final pulumi.Input<List<ClusterComputeResource>?>? computeResources,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided description of the cluster.
  final pulumi.Input<String?>? description,

  /// [Labels](https://cloud.google.com/compute/docs/labeling-resources) applied
  /// to the cluster. Labels can be used to organize clusters and to filter them
  /// in queries.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Network resources available to the cluster. Must contain at most one value.
  /// Keys specify the ID of the network resource by which it can be referenced
  /// elsewhere, and must conform to
  /// [RFC-1034](https://datatracker.ietf.org/doc/html/rfc1034) (lower-case,
  /// alphanumeric, and at most 63 characters).
  /// Structure is documented below.
  required final pulumi.Input<List<ClusterNetworkResource>> networkResources,

  /// The component responsible for scheduling and running workloads on the
  /// cluster as well as providing the user interface for interacting with the
  /// cluster at runtime.
  /// Structure is documented below.
  final pulumi.Input<ClusterOrchestrator?>? orchestrator,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Storage resources available to the cluster. Keys specify the ID of the
  /// storage resource by which it can be referenced elsewhere, and must conform
  /// to [RFC-1034](https://datatracker.ietf.org/doc/html/rfc1034) (lower-case,
  /// alphanumeric, and at most 63 characters).
  /// Structure is documented below.
  final pulumi.Input<List<ClusterStorageResource>?>? storageResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'computeResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterComputeResource>,
            List<Map<String, dynamic>>
          >(
            computeResources,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterComputeResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'labels': ?labels,
      'location': location,
      'networkResources':
          pulumi.Input.mapInputValue<
            List<ClusterNetworkResource>,
            List<Map<String, dynamic>>
          >(
            networkResources,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterNetworkResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'orchestrator':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOrchestrator,
            Map<String, dynamic>
          >(orchestrator, (value) => value.toMap()),
      'project': ?project,
      'storageResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterStorageResource>,
            List<Map<String, dynamic>>
          >(
            storageResources,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterStorageResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      computeResources: pulumi.decodeOptionalInput(
        map['computeResources'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterComputeResource.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      networkResources: pulumi.decodeInput(
        map['networkResources'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterNetworkResource.fromMap),
      ),
      orchestrator: pulumi.decodeOptionalObjectInput(
        map['orchestrator'],
        ClusterOrchestrator.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storageResources: pulumi.decodeOptionalInput(
        map['storageResources'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterStorageResource.fromMap),
      ),
    );
  }
}
