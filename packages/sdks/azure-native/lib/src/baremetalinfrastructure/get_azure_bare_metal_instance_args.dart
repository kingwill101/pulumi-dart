// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_baremetalinfrastructure_get_azure_bare_metal_instance_args_doc}
/// Arguments for getAzureBareMetalInstance.
/// {@endtemplate}
/// {@macro pulumi_baremetalinfrastructure_get_azure_bare_metal_instance_args_doc}
class const GetAzureBareMetalInstanceArgs({
  /// Name of the Azure Bare Metal Instance, also known as the ResourceName.
  required final pulumi.Input<String> azureBareMetalInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBareMetalInstanceName': azureBareMetalInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBareMetalInstanceName: pulumi.decodeInput(
        map['azureBareMetalInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
