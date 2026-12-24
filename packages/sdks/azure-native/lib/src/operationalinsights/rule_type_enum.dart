import 'package:pulumi/pulumi.dart' as pulumi;

/// SummaryRules rule type: User.
enum RuleTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("User");

  static RuleTypeEnum fromValue(String value) => switch (value) {
    "User" => .user,
    _ => throw ArgumentError('Unknown RuleTypeEnum value: $value'),
  };
}
