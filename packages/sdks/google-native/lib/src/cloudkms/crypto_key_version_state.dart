import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the CryptoKeyVersion.
enum CryptoKeyVersionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cryptoKeyVersionStateUnspecified("CRYPTO_KEY_VERSION_STATE_UNSPECIFIED"),
  pendingGeneration("PENDING_GENERATION"),
  enabled("ENABLED"),
  disabled("DISABLED"),
  destroyed("DESTROYED"),
  destroyScheduled("DESTROY_SCHEDULED"),
  pendingImport("PENDING_IMPORT"),
  importFailed("IMPORT_FAILED"),
  generationFailed("GENERATION_FAILED"),
  pendingExternalDestruction("PENDING_EXTERNAL_DESTRUCTION"),
  externalDestructionFailed("EXTERNAL_DESTRUCTION_FAILED");

  static CryptoKeyVersionState fromValue(String value) => switch (value) {
    "CRYPTO_KEY_VERSION_STATE_UNSPECIFIED" => .cryptoKeyVersionStateUnspecified,
    "PENDING_GENERATION" => .pendingGeneration,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    "DESTROYED" => .destroyed,
    "DESTROY_SCHEDULED" => .destroyScheduled,
    "PENDING_IMPORT" => .pendingImport,
    "IMPORT_FAILED" => .importFailed,
    "GENERATION_FAILED" => .generationFailed,
    "PENDING_EXTERNAL_DESTRUCTION" => .pendingExternalDestruction,
    "EXTERNAL_DESTRUCTION_FAILED" => .externalDestructionFailed,
    _ => throw ArgumentError('Unknown CryptoKeyVersionState value: $value'),
  };
}
