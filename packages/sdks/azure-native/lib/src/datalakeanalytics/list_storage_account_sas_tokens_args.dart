// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakeanalytics_list_storage_account_sas_tokens_args_doc}
/// Arguments for listStorageAccountSasTokens.
/// {@endtemplate}
/// {@macro pulumi_datalakeanalytics_list_storage_account_sas_tokens_args_doc}
class const ListStorageAccountSasTokensArgs({
  /// The name of the Data Lake Analytics account.
  required final pulumi.Input<String> accountName,

  /// The name of the Azure storage container for which the SAS token is being requested.
  required final pulumi.Input<String> containerName,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure storage account for which the SAS token is being requested.
  required final pulumi.Input<String> storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'containerName': containerName,
      'resourceGroupName': resourceGroupName,
      'storageAccountName': storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
