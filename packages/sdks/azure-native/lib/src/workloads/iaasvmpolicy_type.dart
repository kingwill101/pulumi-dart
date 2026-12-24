import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy type.
enum IAASVMPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueV1("V1"),
  valueV2("V2");

  static IAASVMPolicyType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "V1" => .valueV1,
    "V2" => .valueV2,
    _ => throw ArgumentError('Unknown IAASVMPolicyType value: $value'),
  };
}
