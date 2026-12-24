// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'system_data_response.dart';
import 'vmss_fabric_profile_response.dart';

/// Result data returned by getPool.
class const GetPoolResult({
  /// Defines how the machine will be handled once it executed a job.
  final dynamic agentProfile,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource id of the DevCenter Project the pool belongs to.
  final String? devCenterProjectResourceId,

  /// Defines the type of fabric the agent will run on.
  final VmssFabricProfileResponse? fabricProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Defines how many resources can there be created at any given time.
  final int? maximumConcurrency,

  /// The name of the resource
  final String? name,

  /// Defines the organization in which the pool will be used.
  final dynamic organizationProfile,

  /// The status of the current operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentProfile': ?agentProfile,
      'azureApiVersion': ?azureApiVersion,
      'devCenterProjectResourceId': ?devCenterProjectResourceId,
      'fabricProfile': ?fabricProfile?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'maximumConcurrency': ?maximumConcurrency,
      'name': ?name,
      'organizationProfile': ?organizationProfile,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentProfile: pulumi.decodeOptional(
        map['agentProfile'],
        (value) => value,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      devCenterProjectResourceId: pulumi.decodeOptional(
        map['devCenterProjectResourceId'],
        pulumi.decodeString,
      ),
      fabricProfile: pulumi.decodeNullableObject(
        map['fabricProfile'],
        VmssFabricProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumConcurrency: pulumi.decodeOptional(
        map['maximumConcurrency'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationProfile: pulumi.decodeOptional(
        map['organizationProfile'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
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
    );
  }
}
