import 'package:pulumi/pulumi.dart' as pulumi;

/// The action for the service tag outbound rule.
enum RuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static RuleAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown RuleAction value: $value'),
  };
}
