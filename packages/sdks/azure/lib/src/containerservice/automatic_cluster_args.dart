// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_cluster_api_server_access.dart';
import 'automatic_cluster_hosted_system.dart';
import 'automatic_cluster_identity.dart';
import 'automatic_cluster_private_cluster.dart';
import 'automatic_cluster_service_mesh.dart';
import 'automatic_cluster_web_app_routing_ingress.dart';

/// {@template pulumi_containerservice_automatic_cluster_automatic_cluster_args_doc}
/// The set of arguments for AutomaticCluster.
/// {@endtemplate}
/// {@macro pulumi_containerservice_automatic_cluster_automatic_cluster_args_doc}
class const AutomaticClusterArgs({
  /// An `apiServerAccess` block as defined below.
  final pulumi.Input<AutomaticClusterApiServerAccess?>? apiServerAccess,

  /// A `hostedSystem` block as defined below.
  final pulumi.Input<AutomaticClusterHostedSystem?>? hostedSystem,

  /// An `identity` block as defined below.
  required final pulumi.Input<AutomaticClusterIdentity> identity,

  /// The location where the Managed Kubernetes Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Managed Kubernetes Cluster to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `privateCluster` block as defined below.
  final pulumi.Input<AutomaticClusterPrivateCluster?>? privateCluster,

  /// Specifies the Resource Group where the Managed Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `serviceMesh` block as defined below.
  final pulumi.Input<AutomaticClusterServiceMesh?>? serviceMesh,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `webAppRoutingIngress` block as defined below.
  final pulumi.Input<AutomaticClusterWebAppRoutingIngress?>?
  webAppRoutingIngress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerAccess':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterApiServerAccess,
            Map<String, dynamic>
          >(apiServerAccess, (value) => value.toMap()),
      'hostedSystem':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterHostedSystem,
            Map<String, dynamic>
          >(hostedSystem, (value) => value.toMap()),
      'identity':
          pulumi.Input.mapInputValue<
            AutomaticClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'privateCluster':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterPrivateCluster,
            Map<String, dynamic>
          >(privateCluster, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceMesh':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterServiceMesh,
            Map<String, dynamic>
          >(serviceMesh, (value) => value.toMap()),
      'tags': ?tags,
      'webAppRoutingIngress':
          ?pulumi.Input.mapOptionalInputValue<
            AutomaticClusterWebAppRoutingIngress,
            Map<String, dynamic>
          >(webAppRoutingIngress, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerAccess: pulumi.decodeOptionalObjectInput(
        map['apiServerAccess'],
        AutomaticClusterApiServerAccess.fromMap,
      ),
      hostedSystem: pulumi.decodeOptionalObjectInput(
        map['hostedSystem'],
        AutomaticClusterHostedSystem.fromMap,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        AutomaticClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateCluster: pulumi.decodeOptionalObjectInput(
        map['privateCluster'],
        AutomaticClusterPrivateCluster.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceMesh: pulumi.decodeOptionalObjectInput(
        map['serviceMesh'],
        AutomaticClusterServiceMesh.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webAppRoutingIngress: pulumi.decodeOptionalObjectInput(
        map['webAppRoutingIngress'],
        AutomaticClusterWebAppRoutingIngress.fromMap,
      ),
    );
  }
}
