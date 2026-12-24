// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_adlsgen2_folder_data_set_args_doc}
/// The set of arguments for ADLSGen2FolderDataSet.
/// {@endtemplate}
/// {@macro pulumi_datashare_adlsgen2_folder_data_set_args_doc}
class const ADLSGen2FolderDataSetArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The name of the dataSet.
  final pulumi.Input<String?>? dataSetName,

  /// File system to which the folder belongs.
  required final pulumi.Input<String> fileSystem,

  /// Folder path within the file system.
  required final pulumi.Input<String> folderPath,

  /// Kind of data set.
  /// Expected value is 'AdlsGen2Folder'.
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
      'dataSetName': ?dataSetName,
      'fileSystem': fileSystem,
      'folderPath': folderPath,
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
      dataSetName: pulumi.decodeOptionalInput(
        map['dataSetName'],
        pulumi.decodeString,
      ),
      fileSystem: pulumi.decodeInput(map['fileSystem'], pulumi.decodeString),
      folderPath: pulumi.decodeInput(map['folderPath'], pulumi.decodeString),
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
