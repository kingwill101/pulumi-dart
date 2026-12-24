import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP Filter Action
enum NetworkRuleIPAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow");

  static NetworkRuleIPAction fromValue(String value) => switch (value) {
    "Allow" => .allow,
    _ => throw ArgumentError('Unknown NetworkRuleIPAction value: $value'),
  };
}
