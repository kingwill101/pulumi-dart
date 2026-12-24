// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretsynccontroller_get_azure_key_vault_secret_provider_class_args_doc}
/// Arguments for getAzureKeyVaultSecretProviderClass.
/// {@endtemplate}
/// {@macro pulumi_secretsynccontroller_get_azure_key_vault_secret_provider_class_args_doc}
class const GetAzureKeyVaultSecretProviderClassArgs({
  /// The name of the AzureKeyVaultSecretProviderClass
  required final pulumi.Input<String> azureKeyVaultSecretProviderClassName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureKeyVaultSecretProviderClassName':
          azureKeyVaultSecretProviderClassName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureKeyVaultSecretProviderClassName: pulumi.decodeInput(
        map['azureKeyVaultSecretProviderClassName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
