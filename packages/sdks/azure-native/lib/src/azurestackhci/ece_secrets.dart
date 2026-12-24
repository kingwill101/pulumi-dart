import 'package:pulumi/pulumi.dart' as pulumi;

/// Secret name expected for Enterprise Cloud Engine (ECE) deployment.
enum EceSecrets(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureStackLCMUserCredential("AzureStackLCMUserCredential"),
  defaultARBApplication("DefaultARBApplication"),
  localAdminCredential("LocalAdminCredential"),
  witnessStorageKey("WitnessStorageKey");

  static EceSecrets fromValue(String value) => switch (value) {
    "AzureStackLCMUserCredential" => .azureStackLCMUserCredential,
    "DefaultARBApplication" => .defaultARBApplication,
    "LocalAdminCredential" => .localAdminCredential,
    "WitnessStorageKey" => .witnessStorageKey,
    _ => throw ArgumentError('Unknown EceSecrets value: $value'),
  };
}
