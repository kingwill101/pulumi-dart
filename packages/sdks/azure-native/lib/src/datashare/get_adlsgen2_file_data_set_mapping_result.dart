// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getADLSGen2FileDataSetMapping.
class const GetADLSGen2FileDataSetMappingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The id of the source data set.
  final String? dataSetId,

  /// Gets the status of the data set mapping.
  final String? dataSetMappingStatus,

  /// File path within the file system.
  final String? filePath,

  /// File system to which the file belongs.
  final String? fileSystem,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of data set mapping.
  /// Expected value is 'AdlsGen2File'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Type of output file
  final String? outputType,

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
      'filePath': ?filePath,
      'fileSystem': ?fileSystem,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'outputType': ?outputType,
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
      filePath: pulumi.decodeOptional(map['filePath'], pulumi.decodeString),
      fileSystem: pulumi.decodeOptional(map['fileSystem'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputType: pulumi.decodeOptional(map['outputType'], pulumi.decodeString),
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
