import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicate whether the policy allows or denies access.
enum PolicyStatementEffect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLLOW("Allow"),
  dENY("Deny");

  static PolicyStatementEffect fromValue(String value) => switch (value) {
    "Allow" => .aLLOW,
    "Deny" => .dENY,
    _ => throw ArgumentError('Unknown PolicyStatementEffect value: $value'),
  };
}
