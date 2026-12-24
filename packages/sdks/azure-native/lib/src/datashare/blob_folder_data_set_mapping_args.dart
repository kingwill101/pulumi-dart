// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_blob_folder_data_set_mapping_args_doc}
/// The set of arguments for BlobFolderDataSetMapping.
/// {@endtemplate}
/// {@macro pulumi_datashare_blob_folder_data_set_mapping_args_doc}
class const BlobFolderDataSetMappingArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Container that has the file path.
  required final pulumi.Input<String> containerName,

  /// The id of the source data set.
  required final pulumi.Input<String> dataSetId,

  /// The name of the data set mapping to be created.
  final pulumi.Input<String?>? dataSetMappingName,

  /// Kind of data set mapping.
  /// Expected value is 'BlobFolder'.
  required final pulumi.Input<String> kind,

  /// Prefix for blob folder
  required final pulumi.Input<String> prefix,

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
      'containerName': containerName,
      'dataSetId': dataSetId,
      'dataSetMappingName': ?dataSetMappingName,
      'kind': kind,
      'prefix': prefix,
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
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      dataSetMappingName: pulumi.decodeOptionalInput(
        map['dataSetMappingName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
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
