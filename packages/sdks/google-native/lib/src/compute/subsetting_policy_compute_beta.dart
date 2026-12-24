import 'package:pulumi/pulumi.dart' as pulumi;

enum SubsettingPolicyComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  consistentHashSubsetting("CONSISTENT_HASH_SUBSETTING"),
  none("NONE");

  static SubsettingPolicyComputeBeta fromValue(String value) => switch (value) {
    "CONSISTENT_HASH_SUBSETTING" => .consistentHashSubsetting,
    "NONE" => .none,
    _ => throw ArgumentError(
      'Unknown SubsettingPolicyComputeBeta value: $value',
    ),
  };
}
