// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getBlobFolderDataSetMapping.
class const GetBlobFolderDataSetMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Container that has the file path.
  final String? containerName,

  /// The id of the source data set.
  final String? dataSetId,

  /// Gets the status of the data set mapping.
  final String? dataSetMappingStatus,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set mapping.
  /// Expected value is 'BlobFolder'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Prefix for blob folder
  final String? prefix,

  /// Provisioning state of the data set mapping.
  final String? provisioningState,

  /// Resource group of storage account.
  final String? resourceGroup,

  /// Storage account name of the source data set.
  final String? storageAccountName,

  /// Subscription id of storage account.
  final String? subscriptionId,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Type of the azure resource
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerName': ?containerName,
      'dataSetId': ?dataSetId,
      'dataSetMappingStatus': ?dataSetMappingStatus,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'prefix': ?prefix,
      'provisioningState': ?provisioningState,
      'resourceGroup': ?resourceGroup,
      'storageAccountName': ?storageAccountName,
      'subscriptionId': ?subscriptionId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptional(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      dataSetMappingStatus: pulumi.decodeOptional(
        map['dataSetMappingStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptional(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
