// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'wsfc_domain_profile_response.dart';

/// Result data returned by getSqlVirtualMachineGroup.
class const GetSqlVirtualMachineGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Cluster type.
  final String? clusterConfiguration,

  /// Type of cluster manager: Windows Server Failover Cluster (WSFC), implied by the scale type of the group and the OS type.
  final String? clusterManagerType,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state to track the async operation status.
  final String? provisioningState,

  /// Scale type.
  final String? scaleType,

  /// SQL image offer. Examples may include SQL2016-WS2016, SQL2017-WS2016.
  final String? sqlImageOffer,

  /// SQL image sku.
  final String? sqlImageSku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Cluster Active Directory domain profile.
  final WsfcDomainProfileResponse? wsfcDomainProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clusterConfiguration': ?clusterConfiguration,
      'clusterManagerType': ?clusterManagerType,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scaleType': ?scaleType,
      'sqlImageOffer': ?sqlImageOffer,
      'sqlImageSku': ?sqlImageSku,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'wsfcDomainProfile': ?wsfcDomainProfile?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clusterConfiguration: pulumi.decodeOptional(
        map['clusterConfiguration'],
        pulumi.decodeString,
      ),
      clusterManagerType: pulumi.decodeOptional(
        map['clusterManagerType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scaleType: pulumi.decodeOptional(map['scaleType'], pulumi.decodeString),
      sqlImageOffer: pulumi.decodeOptional(
        map['sqlImageOffer'],
        pulumi.decodeString,
      ),
      sqlImageSku: pulumi.decodeOptional(
        map['sqlImageSku'],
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
      wsfcDomainProfile: pulumi.decodeNullableObject(
        map['wsfcDomainProfile'],
        WsfcDomainProfileResponse.fromMap,
      ),
    );
  }
}
