import 'package:pulumi/pulumi.dart' as pulumi;

/// Distribution strategy used for zone allocation policy.
enum ZoneDistributionStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bestEffortSingleZone("BestEffortSingleZone"),
  prioritized("Prioritized"),
  bestEffortBalanced("BestEffortBalanced"),
  strictBalanced("StrictBalanced");

  static ZoneDistributionStrategy fromValue(String value) => switch (value) {
    "BestEffortSingleZone" => .bestEffortSingleZone,
    "Prioritized" => .prioritized,
    "BestEffortBalanced" => .bestEffortBalanced,
    "StrictBalanced" => .strictBalanced,
    _ => throw ArgumentError('Unknown ZoneDistributionStrategy value: $value'),
  };
}
