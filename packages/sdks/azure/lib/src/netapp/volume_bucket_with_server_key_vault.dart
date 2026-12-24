// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeBucketWithServerKeyVault({
  /// The URI of the Azure Key Vault that stores the bucket server certificate.
  required final pulumi.Input<String> certificateKeyVaultUri,

  /// The name of the certificate object inside the Key Vault.
  required final pulumi.Input<String> certificateName,

  /// The URI of the Azure Key Vault used to store the generated bucket access and secret keys. May be the same vault as `certificateKeyVaultUri` but the documentation recommends using two separate vaults.
  required final pulumi.Input<String> credentialsKeyVaultUri,

  /// The name of the secret in `credentialsKeyVaultUri` that stores the generated bucket credentials. The Key Vault secret value is a JSON document with `accessKeyId` and `secretAccessKey` properties.
  ///
  /// &gt; **Note:** When `keyVault` is used, the parent NetApp account must have a system-assigned managed identity (`identity { type = "SystemAssigned" }` on `azure.netapp.Account`). That identity is the principal that needs Key Vault access. Grant it `Get, List, Update, Create, Import, ManageContacts, GetIssuers, ListIssuers, SetIssuers, DeleteIssuers` certificate permissions on `certificateKeyVaultUri` and `Get, List, Set, Delete` secret permissions on `credentialsKeyVaultUri`.
  required final pulumi.Input<String> credentialsSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateKeyVaultUri': certificateKeyVaultUri,
      'certificateName': certificateName,
      'credentialsKeyVaultUri': credentialsKeyVaultUri,
      'credentialsSecretName': credentialsSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateKeyVaultUri: pulumi.decodeInput(
        map['certificateKeyVaultUri'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      credentialsKeyVaultUri: pulumi.decodeInput(
        map['credentialsKeyVaultUri'],
        pulumi.decodeString,
      ),
      credentialsSecretName: pulumi.decodeInput(
        map['credentialsSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
