// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurelargeinstance_get_azure_large_storage_instance_args_doc}
/// Arguments for getAzureLargeStorageInstance.
/// {@endtemplate}
/// {@macro pulumi_azurelargeinstance_get_azure_large_storage_instance_args_doc}
class const GetAzureLargeStorageInstanceArgs({
  /// Name of the AzureLargeStorageInstance.
  required final pulumi.Input<String> azureLargeStorageInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLargeStorageInstanceName': azureLargeStorageInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLargeStorageInstanceName: pulumi.decodeInput(
        map['azureLargeStorageInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
