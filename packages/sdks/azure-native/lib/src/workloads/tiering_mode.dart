import 'package:pulumi/pulumi.dart' as pulumi;

/// Tiering Mode to control automatic tiering of recovery points. Supported values are:
/// 1. TierRecommended: Tier all recovery points recommended to be tiered
/// 2. TierAfter: Tier all recovery points after a fixed period, as specified in duration + durationType below.
/// 3. DoNotTier: Do not tier any recovery points
enum TieringMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueTierRecommended("TierRecommended"),
  valueTierAfter("TierAfter"),
  valueDoNotTier("DoNotTier");

  static TieringMode fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "TierRecommended" => .valueTierRecommended,
    "TierAfter" => .valueTierAfter,
    "DoNotTier" => .valueDoNotTier,
    _ => throw ArgumentError('Unknown TieringMode value: $value'),
  };
}
