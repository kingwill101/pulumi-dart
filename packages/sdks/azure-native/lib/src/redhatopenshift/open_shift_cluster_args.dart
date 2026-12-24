// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apiserver_profile.dart';
import 'cluster_profile.dart';
import 'ingress_profile.dart';
import 'master_profile.dart';
import 'network_profile.dart';
import 'service_principal_profile.dart';
import 'worker_profile.dart';

/// {@template pulumi_redhatopenshift_open_shift_cluster_args_doc}
/// The set of arguments for OpenShiftCluster.
/// {@endtemplate}
/// {@macro pulumi_redhatopenshift_open_shift_cluster_args_doc}
class const OpenShiftClusterArgs({
  /// The cluster API server profile.
  final pulumi.Input<APIServerProfile?>? apiserverProfile,

  /// The cluster profile.
  final pulumi.Input<ClusterProfile?>? clusterProfile,

  /// The cluster ingress profiles.
  final pulumi.Input<List<IngressProfile>?>? ingressProfiles,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The cluster master profile.
  final pulumi.Input<MasterProfile?>? masterProfile,

  /// The cluster network profile.
  final pulumi.Input<NetworkProfile?>? networkProfile,

  /// The cluster provisioning state.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the OpenShift cluster resource.
  final pulumi.Input<String?>? resourceName,

  /// The cluster service principal profile.
  final pulumi.Input<ServicePrincipalProfile?>? servicePrincipalProfile,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The cluster worker profiles.
  final pulumi.Input<List<WorkerProfile>?>? workerProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiserverProfile':
          ?pulumi.Input.mapOptionalInputValue<
            APIServerProfile,
            Map<String, dynamic>
          >(apiserverProfile, (value) => value.toMap()),
      'clusterProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterProfile,
            Map<String, dynamic>
          >(clusterProfile, (value) => value.toMap()),
      'ingressProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<IngressProfile>,
            List<Map<String, dynamic>>
          >(
            ingressProfiles,
            (value) =>
                pulumi.Input.encodeList<IngressProfile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'masterProfile':
          ?pulumi.Input.mapOptionalInputValue<
            MasterProfile,
            Map<String, dynamic>
          >(masterProfile, (value) => value.toMap()),
      'networkProfile':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkProfile,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'servicePrincipalProfile':
          ?pulumi.Input.mapOptionalInputValue<
            ServicePrincipalProfile,
            Map<String, dynamic>
          >(servicePrincipalProfile, (value) => value.toMap()),
      'tags': ?tags,
      'workerProfiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerProfile>,
            List<Map<String, dynamic>>
          >(
            workerProfiles,
            (value) =>
                pulumi.Input.encodeList<WorkerProfile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiserverProfile: pulumi.decodeOptionalObjectInput(
        map['apiserverProfile'],
        APIServerProfile.fromMap,
      ),
      clusterProfile: pulumi.decodeOptionalObjectInput(
        map['clusterProfile'],
        ClusterProfile.fromMap,
      ),
      ingressProfiles: pulumi.decodeOptionalInput(
        map['ingressProfiles'],
        (value) => pulumi.decodeObjectList(value, IngressProfile.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      masterProfile: pulumi.decodeOptionalObjectInput(
        map['masterProfile'],
        MasterProfile.fromMap,
      ),
      networkProfile: pulumi.decodeOptionalObjectInput(
        map['networkProfile'],
        NetworkProfile.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      servicePrincipalProfile: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalProfile'],
        ServicePrincipalProfile.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerProfiles: pulumi.decodeOptionalInput(
        map['workerProfiles'],
        (value) => pulumi.decodeObjectList(value, WorkerProfile.fromMap),
      ),
    );
  }
}
