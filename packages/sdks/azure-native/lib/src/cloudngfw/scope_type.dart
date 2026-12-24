import 'package:pulumi/pulumi.dart' as pulumi;

/// Rulestack Type
enum ScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLOCAL("LOCAL"),
  valueGLOBAL("GLOBAL");

  static ScopeType fromValue(String value) => switch (value) {
    "LOCAL" => .valueLOCAL,
    "GLOBAL" => .valueGLOBAL,
    _ => throw ArgumentError('Unknown ScopeType value: $value'),
  };
}
