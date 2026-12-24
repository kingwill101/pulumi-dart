// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_baremetalinfrastructure_get_azure_bare_metal_storage_instance_args_doc}
/// Arguments for getAzureBareMetalStorageInstance.
/// {@endtemplate}
/// {@macro pulumi_baremetalinfrastructure_get_azure_bare_metal_storage_instance_args_doc}
class const GetAzureBareMetalStorageInstanceArgs({
  /// Name of the Azure Bare Metal Storage Instance, also known as the ResourceName.
  required final pulumi.Input<String> azureBareMetalStorageInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalStorageInstanceName': azureBareMetalStorageInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalStorageInstanceName: pulumi.decodeInput(
        map['azureBareMetalStorageInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
