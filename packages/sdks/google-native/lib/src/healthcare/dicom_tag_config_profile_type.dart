import 'package:pulumi/pulumi.dart' as pulumi;

/// Base profile type for handling DICOM tags.
enum DicomTagConfigProfileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  profileTypeUnspecified("PROFILE_TYPE_UNSPECIFIED"),
  minimalKeepListProfile("MINIMAL_KEEP_LIST_PROFILE"),
  attributeConfidentialityBasicProfile(
    "ATTRIBUTE_CONFIDENTIALITY_BASIC_PROFILE",
  ),
  keepAllProfile("KEEP_ALL_PROFILE"),
  deidentifyTagContents("DEIDENTIFY_TAG_CONTENTS");

  static DicomTagConfigProfileType fromValue(String value) => switch (value) {
    "PROFILE_TYPE_UNSPECIFIED" => .profileTypeUnspecified,
    "MINIMAL_KEEP_LIST_PROFILE" => .minimalKeepListProfile,
    "ATTRIBUTE_CONFIDENTIALITY_BASIC_PROFILE" =>
      .attributeConfidentialityBasicProfile,
    "KEEP_ALL_PROFILE" => .keepAllProfile,
    "DEIDENTIFY_TAG_CONTENTS" => .deidentifyTagContents,
    _ => throw ArgumentError('Unknown DicomTagConfigProfileType value: $value'),
  };
}
