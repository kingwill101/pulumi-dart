// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_api_server_profile.dart';
import 'cluster_cluster_profile.dart';
import 'cluster_ingress_profile.dart';
import 'cluster_main_profile.dart';
import 'cluster_network_profile.dart';
import 'cluster_service_principal.dart';
import 'cluster_worker_profile.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// An `apiServerProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterApiServerProfile?>? apiServerProfile,

  /// A `clusterProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterClusterProfile?>? clusterProfile,

  /// The Red Hat OpenShift cluster console URL.
  final pulumi.Input<String?>? consoleUrl,

  /// An `ingressProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterIngressProfile?>? ingressProfile,

  /// The location where the Azure Red Hat OpenShift Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `mainProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterMainProfile?>? mainProfile,

  /// The name of the Azure Red Hat OpenShift Cluster to create. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `networkProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterNetworkProfile?>? networkProfile,

  /// Specifies the Resource Group where the Azure Red Hat OpenShift Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `servicePrincipal` block as defined below.
  final pulumi.Input<ClusterServicePrincipal?>? servicePrincipal,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `workerProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ClusterWorkerProfile?>? workerProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiServerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterApiServerProfile,
            Map<String, dynamic>
          >(apiServerProfile, (value) => value.toMap()),
      'clusterProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterProfile,
            Map<String, dynamic>
          >(clusterProfile, (value) => value.toMap()),
      'consoleUrl': ?consoleUrl,
      'ingressProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIngressProfile,
            Map<String, dynamic>
          >(ingressProfile, (value) => value.toMap()),
      'location': ?location,
      'mainProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterMainProfile,
            Map<String, dynamic>
          >(mainProfile, (value) => value.toMap()),
      'name': ?name,
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'servicePrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
      'tags': ?tags,
      'workerProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterWorkerProfile,
            Map<String, dynamic>
          >(workerProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiServerProfile: pulumi.decodeOptionalObjectInput(
        map['apiServerProfile'],
        ClusterApiServerProfile.fromMap,
      ),
      clusterProfile: pulumi.decodeOptionalObjectInput(
        map['clusterProfile'],
        ClusterClusterProfile.fromMap,
      ),
      consoleUrl: pulumi.decodeOptionalInput(
        map['consoleUrl'],
        pulumi.decodeString,
      ),
      ingressProfile: pulumi.decodeOptionalObjectInput(
        map['ingressProfile'],
        ClusterIngressProfile.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mainProfile: pulumi.decodeOptionalObjectInput(
        map['mainProfile'],
        ClusterMainProfile.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        ClusterNetworkProfile.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeOptionalObjectInput(
        map['servicePrincipal'],
        ClusterServicePrincipal.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerProfile: pulumi.decodeOptionalObjectInput(
        map['workerProfile'],
        ClusterWorkerProfile.fromMap,
      ),
    );
  }
}
