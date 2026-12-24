import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP Filter Action
enum NetworkRuleIPAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow");

  static NetworkRuleIPAction fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    _ => throw ArgumentError('Unknown NetworkRuleIPAction value: $value'),
  };
}
