import 'package:pulumi/pulumi.dart' as pulumi;

/// The security provider name.
enum SecurityProviderName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueZScaler("ZScaler"),
  valueIBoss("IBoss"),
  valueCheckpoint("Checkpoint");

  static SecurityProviderName fromValue(String value) => switch (value) {
    "ZScaler" => .valueZScaler,
    "IBoss" => .valueIBoss,
    "Checkpoint" => .valueCheckpoint,
    _ => throw ArgumentError('Unknown SecurityProviderName value: $value'),
  };
}
