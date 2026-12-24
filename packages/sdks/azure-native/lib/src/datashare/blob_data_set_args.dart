// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_blob_data_set_args_doc}
/// The set of arguments for BlobDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_blob_data_set_args_doc}
class const BlobDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// Container that has the file path.
  required final pulumi.Input<String> containerName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// File path within the source data set
  required final pulumi.Input<String> filePath,

  /// Kind of data set.
  /// Expected value is 'Blob'.
  required final pulumi.Input<String> kind,

  /// Resource group of storage account
  required final pulumi.Input<String> resourceGroup,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the share to add the data set to.
  required final pulumi.Input<String> shareName,

  /// Storage account name of the source data set
  required final pulumi.Input<String> storageAccountName,

  /// Subscription id of storage account
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'containerName': containerName,
      'dataSetName': ?dataSetName,
      'filePath': filePath,
      'kind': kind,
      'resourceGroup': resourceGroup,
      'resourceGroupName': resourceGroupName,
      'shareName': shareName,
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
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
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
