import 'package:pulumi/pulumi.dart' as pulumi;

/// Answer this query with a behavior rather than DNS data.
enum ResponsePolicyRuleBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  behaviorUnspecified("behaviorUnspecified"),
  bypassResponsePolicy("bypassResponsePolicy");

  static ResponsePolicyRuleBehavior fromValue(String value) => switch (value) {
    "behaviorUnspecified" => .behaviorUnspecified,
    "bypassResponsePolicy" => .bypassResponsePolicy,
    _ => throw ArgumentError(
      'Unknown ResponsePolicyRuleBehavior value: $value',
    ),
  };
}
