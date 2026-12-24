// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RAI External SafetyProvider schema properties.
class const RaiExternalSafetyProviderSchemaProperties({
  /// The Key Vault URI that contains the api key for safety provider urls.
  final pulumi.Input<String?>? keyVaultUri,

  /// The managed identity to access the Key Vault.
  final pulumi.Input<String?>? managedIdentity,

  /// Safety provider mode sync/async.
  final pulumi.Input<String?>? mode,

  /// The unique identifier of the safety provider.
  final pulumi.Input<String?>? providerId,

  /// Name of the safety provider.
  final pulumi.Input<String?>? providerName,

  /// The name of the secret in Key Vault that contains the api key to access the webhook.
  final pulumi.Input<String?>? secretName,

  /// Webhook URL for the safety provider.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultUri': ?keyVaultUri,
      'managedIdentity': ?managedIdentity,
      'mode': ?mode,
      'providerId': ?providerId,
      'providerName': ?providerName,
      'secretName': ?secretName,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      managedIdentity: pulumi.decodeOptionalInput(
        map['managedIdentity'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      providerId: pulumi.decodeOptionalInput(
        map['providerId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
