import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of trust policy.
enum TrustPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotary("Notary");

  static TrustPolicyType fromValue(String value) => switch (value) {
    "Notary" => .valueNotary,
    _ => throw ArgumentError('Unknown TrustPolicyType value: $value'),
  };
}
