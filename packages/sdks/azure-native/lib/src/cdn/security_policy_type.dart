import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the Security policy to create.
enum SecurityPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  webApplicationFirewall("WebApplicationFirewall");

  static SecurityPolicyType fromValue(String value) => switch (value) {
    "WebApplicationFirewall" => .webApplicationFirewall,
    _ => throw ArgumentError('Unknown SecurityPolicyType value: $value'),
  };
}
