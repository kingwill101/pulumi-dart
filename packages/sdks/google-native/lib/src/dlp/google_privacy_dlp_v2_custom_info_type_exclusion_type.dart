import 'package:pulumi/pulumi.dart' as pulumi;

/// If set to EXCLUSION_TYPE_EXCLUDE this infoType will not cause a finding to be returned. It still can be used for rules matching.
enum GooglePrivacyDlpV2CustomInfoTypeExclusionType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  exclusionTypeUnspecified("EXCLUSION_TYPE_UNSPECIFIED"),
  exclusionTypeExclude("EXCLUSION_TYPE_EXCLUDE");

  static GooglePrivacyDlpV2CustomInfoTypeExclusionType fromValue(
    String value,
  ) => switch (value) {
    "EXCLUSION_TYPE_UNSPECIFIED" => .exclusionTypeUnspecified,
    "EXCLUSION_TYPE_EXCLUDE" => .exclusionTypeExclude,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2CustomInfoTypeExclusionType value: $value',
    ),
  };
}
