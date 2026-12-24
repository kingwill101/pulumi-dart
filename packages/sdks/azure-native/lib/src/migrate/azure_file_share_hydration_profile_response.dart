// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure file share profile for hydration of application folders not mounted on
/// the container file system.
class const AzureFileShareHydrationProfileResponse({
  /// Gets or sets the cloud directory path of the directory on azure file share.
  final pulumi.Input<String?>? azureFileShareDirPath,

  /// Gets or sets the name of the azure file share.
  final pulumi.Input<String?>? azureFileShareName,

  /// Gets or sets the name of the azure file share resource group.
  final pulumi.Input<String?>? azureFileShareResourceGroup,

  /// Gets or sets the name of the azure file share storage account.
  final pulumi.Input<String?>? azureFileShareStorageAccount,

  /// Gets or sets the subscription id of the azure file share.
  final pulumi.Input<String?>? azureFileShareSubscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFileShareDirPath': ?azureFileShareDirPath,
      'azureFileShareName': ?azureFileShareName,
      'azureFileShareResourceGroup': ?azureFileShareResourceGroup,
      'azureFileShareStorageAccount': ?azureFileShareStorageAccount,
      'azureFileShareSubscriptionId': ?azureFileShareSubscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFileShareDirPath: pulumi.decodeOptionalInput(
        map['azureFileShareDirPath'],
        pulumi.decodeString,
      ),
      azureFileShareName: pulumi.decodeOptionalInput(
        map['azureFileShareName'],
        pulumi.decodeString,
      ),
      azureFileShareResourceGroup: pulumi.decodeOptionalInput(
        map['azureFileShareResourceGroup'],
        pulumi.decodeString,
      ),
      azureFileShareStorageAccount: pulumi.decodeOptionalInput(
        map['azureFileShareStorageAccount'],
        pulumi.decodeString,
      ),
      azureFileShareSubscriptionId: pulumi.decodeOptionalInput(
        map['azureFileShareSubscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
