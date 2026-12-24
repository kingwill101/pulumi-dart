import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of enablement rule
enum EnablementRules(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  multiFactorAuthentication("MultiFactorAuthentication"),
  justification("Justification"),
  ticketing("Ticketing");

  static EnablementRules fromValue(String value) => switch (value) {
    "MultiFactorAuthentication" => .multiFactorAuthentication,
    "Justification" => .justification,
    "Ticketing" => .ticketing,
    _ => throw ArgumentError('Unknown EnablementRules value: $value'),
  };
}
