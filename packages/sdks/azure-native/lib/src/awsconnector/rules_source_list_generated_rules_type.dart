import 'package:pulumi/pulumi.dart' as pulumi;

/// Property generatedRulesType
enum RulesSourceListGeneratedRulesType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLOWLIST("ALLOWLIST"),
  dENYLIST("DENYLIST");

  static RulesSourceListGeneratedRulesType fromValue(String value) =>
      switch (value) {
        "ALLOWLIST" => .aLLOWLIST,
        "DENYLIST" => .dENYLIST,
        _ => throw ArgumentError(
          'Unknown RulesSourceListGeneratedRulesType value: $value',
        ),
      };
}
