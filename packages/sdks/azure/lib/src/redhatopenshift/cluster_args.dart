// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_api_server_profile.dart';
import 'cluster_cluster_profile.dart';
import 'cluster_ingress_profile.dart';
import 'cluster_main_profile.dart';
import 'cluster_network_profile.dart';
import 'cluster_service_principal.dart';
import 'cluster_worker_profile.dart';

/// {@template pulumi_redhatopenshift_cluster_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_redhatopenshift_cluster_cluster_args_doc}
class const ClusterArgs({
  /// An `apiServerProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterApiServerProfile> apiServerProfile,

  /// A `clusterProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterClusterProfile> clusterProfile,

  /// An `ingressProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterIngressProfile> ingressProfile,

  /// The location where the Azure Red Hat OpenShift Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `mainProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterMainProfile> mainProfile,

  /// The name of the Azure Red Hat OpenShift Cluster to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterNetworkProfile> networkProfile,

  /// Specifies the Resource Group where the Azure Red Hat OpenShift Cluster should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `servicePrincipal` block as defined below.
  required final pulumi.Input<ClusterServicePrincipal> servicePrincipal,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `workerProfile` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<ClusterWorkerProfile> workerProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerProfile':
          pulumi.Input.mapInputValue<
            ClusterApiServerProfile,
            Map<String, dynamic>
          >(apiServerProfile, (value) => value.toMap()),
      'clusterProfile':
          pulumi.Input.mapInputValue<
            ClusterClusterProfile,
            Map<String, dynamic>
          >(clusterProfile, (value) => value.toMap()),
      'ingressProfile':
          pulumi.Input.mapInputValue<
            ClusterIngressProfile,
            Map<String, dynamic>
          >(ingressProfile, (value) => value.toMap()),
      'location': ?location,
      'mainProfile':
          pulumi.Input.mapInputValue<ClusterMainProfile, Map<String, dynamic>>(
            mainProfile,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'networkProfile':
          pulumi.Input.mapInputValue<
            ClusterNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'servicePrincipal':
          pulumi.Input.mapInputValue<
            ClusterServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
      'tags': ?tags,
      'workerProfile':
          pulumi.Input.mapInputValue<
            ClusterWorkerProfile,
            Map<String, dynamic>
          >(workerProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerProfile: pulumi.decodeObjectInput(
        map['apiServerProfile'],
        ClusterApiServerProfile.fromMap,
      ),
      clusterProfile: pulumi.decodeObjectInput(
        map['clusterProfile'],
        ClusterClusterProfile.fromMap,
      ),
      ingressProfile: pulumi.decodeObjectInput(
        map['ingressProfile'],
        ClusterIngressProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mainProfile: pulumi.decodeObjectInput(
        map['mainProfile'],
        ClusterMainProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        ClusterNetworkProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeObjectInput(
        map['servicePrincipal'],
        ClusterServicePrincipal.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerProfile: pulumi.decodeObjectInput(
        map['workerProfile'],
        ClusterWorkerProfile.fromMap,
      ),
    );
  }
}
