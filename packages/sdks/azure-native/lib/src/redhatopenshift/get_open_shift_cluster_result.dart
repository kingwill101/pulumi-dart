// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apiserver_profile_response.dart';
import 'cluster_profile_response.dart';
import 'console_profile_response.dart';
import 'ingress_profile_response.dart';
import 'master_profile_response.dart';
import 'network_profile_response.dart';
import 'service_principal_profile_response.dart';
import 'system_data_response.dart';
import 'worker_profile_response.dart';

/// Result data returned by getOpenShiftCluster.
class const GetOpenShiftClusterResult({
  /// The cluster API server profile.
  final APIServerProfileResponse? apiserverProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The cluster profile.
  final ClusterProfileResponse? clusterProfile,

  /// The console profile.
  final ConsoleProfileResponse? consoleProfile,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The cluster ingress profiles.
  final List<IngressProfileResponse>? ingressProfiles,

  /// The geo-location where the resource lives
  final String? location,

  /// The cluster master profile.
  final MasterProfileResponse? masterProfile,

  /// The name of the resource
  final String? name,

  /// The cluster network profile.
  final NetworkProfileResponse? networkProfile,

  /// The cluster provisioning state.
  final String? provisioningState,

  /// The cluster service principal profile.
  final ServicePrincipalProfileResponse? servicePrincipalProfile,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The cluster worker profiles.
  final List<WorkerProfileResponse>? workerProfiles,

  /// The cluster worker profiles status.
  final List<WorkerProfileResponse>? workerProfilesStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiserverProfile': ?apiserverProfile?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'clusterProfile': ?clusterProfile?.toMap(),
      'consoleProfile': ?consoleProfile?.toMap(),
      'id': ?id,
      'ingressProfiles': ?switch (ingressProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IngressProfileResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'masterProfile': ?masterProfile?.toMap(),
      'name': ?name,
      'networkProfile': ?networkProfile?.toMap(),
      'provisioningState': ?provisioningState,
      'servicePrincipalProfile': ?servicePrincipalProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'workerProfiles': ?switch (workerProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<WorkerProfileResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'workerProfilesStatus': ?switch (workerProfilesStatus) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<WorkerProfileResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiserverProfile: pulumi.decodeNullableObject(
        map['apiserverProfile'],
        APIServerProfileResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterProfile: pulumi.decodeNullableObject(
        map['clusterProfile'],
        ClusterProfileResponse.fromMap,
      ),
      consoleProfile: pulumi.decodeNullableObject(
        map['consoleProfile'],
        ConsoleProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressProfiles: pulumi.decodeOptional(
        map['ingressProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, IngressProfileResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      masterProfile: pulumi.decodeNullableObject(
        map['masterProfile'],
        MasterProfileResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkProfile: pulumi.decodeNullableObject(
        map['networkProfile'],
        NetworkProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      servicePrincipalProfile: pulumi.decodeNullableObject(
        map['servicePrincipalProfile'],
        ServicePrincipalProfileResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      workerProfiles: pulumi.decodeOptional(
        map['workerProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerProfileResponse.fromMap),
      ),
      workerProfilesStatus: pulumi.decodeOptional(
        map['workerProfilesStatus'],
        (value) =>
            pulumi.decodeObjectList(value, WorkerProfileResponse.fromMap),
      ),
    );
  }
}
