import 'package:pulumi/pulumi.dart' as pulumi;

/// Answer this query with a behavior rather than DNS data.
enum ResponsePolicyRuleBehaviorDnsV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  behaviorUnspecified("behaviorUnspecified"),
  bypassResponsePolicy("bypassResponsePolicy");

  static ResponsePolicyRuleBehaviorDnsV1beta2 fromValue(String value) =>
      switch (value) {
        "behaviorUnspecified" => .behaviorUnspecified,
        "bypassResponsePolicy" => .bypassResponsePolicy,
        _ => throw ArgumentError(
          'Unknown ResponsePolicyRuleBehaviorDnsV1beta2 value: $value',
        ),
      };
}
