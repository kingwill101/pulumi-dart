import 'package:pulumi/pulumi.dart' as pulumi;

/// Tag filtering profile that determines which tags to keep/remove.
enum DicomConfigFilterProfileHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tagFilterProfileUnspecified("TAG_FILTER_PROFILE_UNSPECIFIED"),
  minimalKeepListProfile("MINIMAL_KEEP_LIST_PROFILE"),
  attributeConfidentialityBasicProfile(
    "ATTRIBUTE_CONFIDENTIALITY_BASIC_PROFILE",
  ),
  keepAllProfile("KEEP_ALL_PROFILE"),
  deidentifyTagContents("DEIDENTIFY_TAG_CONTENTS");

  static DicomConfigFilterProfileHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "TAG_FILTER_PROFILE_UNSPECIFIED" => .tagFilterProfileUnspecified,
        "MINIMAL_KEEP_LIST_PROFILE" => .minimalKeepListProfile,
        "ATTRIBUTE_CONFIDENTIALITY_BASIC_PROFILE" =>
          .attributeConfidentialityBasicProfile,
        "KEEP_ALL_PROFILE" => .keepAllProfile,
        "DEIDENTIFY_TAG_CONTENTS" => .deidentifyTagContents,
        _ => throw ArgumentError(
          'Unknown DicomConfigFilterProfileHealthcareV1beta1 value: $value',
        ),
      };
}
