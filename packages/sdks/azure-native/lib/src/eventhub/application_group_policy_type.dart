import 'package:pulumi/pulumi.dart' as pulumi;

/// Application Group Policy types
enum ApplicationGroupPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueThrottlingPolicy("ThrottlingPolicy");

  static ApplicationGroupPolicyType fromValue(String value) => switch (value) {
    "ThrottlingPolicy" => .valueThrottlingPolicy,
    _ => throw ArgumentError(
      'Unknown ApplicationGroupPolicyType value: $value',
    ),
  };
}
