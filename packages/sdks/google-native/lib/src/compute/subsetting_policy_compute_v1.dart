import 'package:pulumi/pulumi.dart' as pulumi;

enum SubsettingPolicyComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  consistentHashSubsetting("CONSISTENT_HASH_SUBSETTING"),
  none("NONE");

  static SubsettingPolicyComputeV1 fromValue(String value) => switch (value) {
    "CONSISTENT_HASH_SUBSETTING" => .consistentHashSubsetting,
    "NONE" => .none,
    _ => throw ArgumentError('Unknown SubsettingPolicyComputeV1 value: $value'),
  };
}
