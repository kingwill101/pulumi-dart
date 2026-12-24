import 'package:pulumi/pulumi.dart' as pulumi;

/// A code that correspond to one type of user-facing message.
enum InstanceMessageCodeMemcacheV1beta2(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  codeUnspecified("CODE_UNSPECIFIED"),
  zoneDistributionUnbalanced("ZONE_DISTRIBUTION_UNBALANCED");

  static InstanceMessageCodeMemcacheV1beta2 fromValue(String value) =>
      switch (value) {
        "CODE_UNSPECIFIED" => .codeUnspecified,
        "ZONE_DISTRIBUTION_UNBALANCED" => .zoneDistributionUnbalanced,
        _ => throw ArgumentError(
          'Unknown InstanceMessageCodeMemcacheV1beta2 value: $value',
        ),
      };
}
