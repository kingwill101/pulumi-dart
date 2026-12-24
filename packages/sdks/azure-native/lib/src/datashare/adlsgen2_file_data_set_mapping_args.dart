// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_adlsgen2_file_data_set_mapping_args_doc}
/// The set of arguments for ADLSGen2FileDataSetMapping.
/// {@endtemplate}
/// {@macro pulumi_datashare_adlsgen2_file_data_set_mapping_args_doc}
class const ADLSGen2FileDataSetMappingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The id of the source data set.
  required final pulumi.Input<String> dataSetId,

  /// The name of the data set mapping to be created.
  final pulumi.Input<String?>? dataSetMappingName,

  /// File path within the file system.
  required final pulumi.Input<String> filePath,

  /// File system to which the file belongs.
  required final pulumi.Input<String> fileSystem,

  /// Kind of data set mapping.
  /// Expected value is 'AdlsGen2File'.
  required final pulumi.Input<String> kind,

  /// Type of output file
  final pulumi.Input<dynamic>? outputType,

  /// Resource group of storage account.
  required final pulumi.Input<String> resourceGroup,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share subscription which will hold the data set sink.
  required final pulumi.Input<String> shareSubscriptionName,

  /// Storage account name of the source data set.
  required final pulumi.Input<String> storageAccountName,

  /// Subscription id of storage account.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'dataSetId': dataSetId,
      'dataSetMappingName': ?dataSetMappingName,
      'filePath': filePath,
      'fileSystem': fileSystem,
      'kind': kind,
      'outputType': ?outputType,
      'resourceGroup': resourceGroup,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'storageAccountName': storageAccountName,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      dataSetMappingName: pulumi.decodeOptionalInput(
        map['dataSetMappingName'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      fileSystem: pulumi.decodeInput(map['fileSystem'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      outputType: pulumi.decodeOptionalInput(
        map['outputType'],
        (value) => value,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
