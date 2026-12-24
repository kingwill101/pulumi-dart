// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurelargeinstance_get_azure_large_instance_args_doc}
/// Arguments for getAzureLargeInstance.
/// {@endtemplate}
/// {@macro pulumi_azurelargeinstance_get_azure_large_instance_args_doc}
class const GetAzureLargeInstanceArgs({
  /// Name of the AzureLargeInstance.
  required final pulumi.Input<String> azureLargeInstanceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureLargeInstanceName': azureLargeInstanceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureLargeInstanceName: pulumi.decodeInput(
        map['azureLargeInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
