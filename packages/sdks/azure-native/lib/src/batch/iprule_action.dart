import 'package:pulumi/pulumi.dart' as pulumi;

/// Action when client IP address is matched.
enum IPRuleAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow");

  static IPRuleAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    _ => throw ArgumentError('Unknown IPRuleAction value: $value'),
  };
}
