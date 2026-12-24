// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNetworkConnection.
class const GetNetworkConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// AAD Join type.
  final String? domainJoinType,

  /// Active Directory domain name
  final String? domainName,

  /// The password for the account used to join domain
  final String? domainPassword,

  /// The username of an Active Directory account (user or service account) that has permissions to create computer objects in Active Directory. Required format: admin@contoso.com.
  final String? domainUsername,

  /// Overall health status of the network connection. Health checks are run on creation, update, and periodically to validate the network connection.
  final String? healthCheckStatus,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The name for resource group where NICs will be placed.
  final String? networkingResourceGroupName,

  /// Active Directory domain Organization Unit (OU)
  final String? organizationUnit,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The subnet to attach Virtual Machines to
  final String? subnetId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'domainJoinType': ?domainJoinType,
      'domainName': ?domainName,
      'domainPassword': ?domainPassword,
      'domainUsername': ?domainUsername,
      'healthCheckStatus': ?healthCheckStatus,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkingResourceGroupName': ?networkingResourceGroupName,
      'organizationUnit': ?organizationUnit,
      'provisioningState': ?provisioningState,
      'subnetId': ?subnetId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      domainJoinType: pulumi.decodeOptional(
        map['domainJoinType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainPassword: pulumi.decodeOptional(
        map['domainPassword'],
        pulumi.decodeString,
      ),
      domainUsername: pulumi.decodeOptional(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      healthCheckStatus: pulumi.decodeOptional(
        map['healthCheckStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkingResourceGroupName: pulumi.decodeOptional(
        map['networkingResourceGroupName'],
        pulumi.decodeString,
      ),
      organizationUnit: pulumi.decodeOptional(
        map['organizationUnit'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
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
