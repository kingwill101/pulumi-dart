// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getADLSGen2FolderDataSetMapping.
class const GetADLSGen2FolderDataSetMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the source data set.
  final String? dataSetId,

  /// Gets the status of the data set mapping.
  final String? dataSetMappingStatus,

  /// File system to which the folder belongs.
  final String? fileSystem,

  /// Folder path within the file system.
  final String? folderPath,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set mapping.
  /// Expected value is 'AdlsGen2Folder'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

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
      'dataSetId': ?dataSetId,
      'dataSetMappingStatus': ?dataSetMappingStatus,
      'fileSystem': ?fileSystem,
      'folderPath': ?folderPath,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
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
      dataSetId: pulumi.decodeOptional(map['dataSetId'], pulumi.decodeString),
      dataSetMappingStatus: pulumi.decodeOptional(
        map['dataSetMappingStatus'],
        pulumi.decodeString,
      ),
      fileSystem: pulumi.decodeOptional(map['fileSystem'], pulumi.decodeString),
      folderPath: pulumi.decodeOptional(map['folderPath'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
