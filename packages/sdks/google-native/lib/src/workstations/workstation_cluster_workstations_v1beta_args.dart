// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_config.dart';
import 'private_cluster_config_workstations_v1beta.dart';

/// {@template pulumi_workstations_v1beta_workstation_cluster_workstations_v1beta_args_doc}
/// The set of arguments for WorkstationCluster.
/// {@endtemplate}
/// {@macro pulumi_workstations_v1beta_workstation_cluster_workstations_v1beta_args_doc}
class const WorkstationClusterWorkstationsV1betaArgs({
  /// Optional. Client-specified annotations.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Optional. Human-readable name for this workstation cluster.
  final pulumi.Input<String?>? displayName,

  /// Optional. Configuration options for a custom domain.
  final pulumi.Input<DomainConfig?>? domainConfig,

  /// Optional. Checksum computed by the server. May be sent on update and delete requests to make sure that the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Optional. [Labels](https://cloud.google.com/workstations/docs/label-resources) that are applied to the workstation cluster and that are also propagated to the underlying Compute Engine resources.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Identifier. Full name of this workstation cluster.
  final pulumi.Input<String?>? name,

  /// Immutable. Name of the Compute Engine network in which instances associated with this workstation cluster will be created.
  final pulumi.Input<String?>? network,

  /// Optional. Configuration for private workstation cluster.
  final pulumi.Input<PrivateClusterConfigWorkstationsV1beta?>?
  privateClusterConfig,
  final pulumi.Input<String?>? project,

  /// Immutable. Name of the Compute Engine subnetwork in which instances associated with this workstation cluster will be created. Must be part of the subnetwork specified for this workstation cluster.
  final pulumi.Input<String?>? subnetwork,

  /// Required. ID to use for the workstation cluster.
  required final pulumi.Input<String> workstationClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'displayName': ?displayName,
      'domainConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainConfig,
            Map<String, dynamic>
          >(domainConfig, (value) => value.toMap()),
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'network': ?network,
      'privateClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateClusterConfigWorkstationsV1beta,
            Map<String, dynamic>
          >(privateClusterConfig, (value) => value.toMap()),
      'project': ?project,
      'subnetwork': ?subnetwork,
      'workstationClusterId': workstationClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainConfig: pulumi.decodeOptionalObjectInput(
        map['domainConfig'],
        DomainConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      privateClusterConfig: pulumi.decodeOptionalObjectInput(
        map['privateClusterConfig'],
        PrivateClusterConfigWorkstationsV1beta.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      workstationClusterId: pulumi.decodeInput(
        map['workstationClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
