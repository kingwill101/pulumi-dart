import 'package:pulumi/pulumi.dart' as pulumi;

/// Default action for scm access restriction if no rules are matched.
enum DefaultAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static DefaultAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown DefaultAction value: $value'),
  };
}
