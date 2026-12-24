import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of archive files in this repository.
enum OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  archiveTypeUnspecified("ARCHIVE_TYPE_UNSPECIFIED"),
  deb("DEB"),
  debSrc("DEB_SRC");

  static OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha
  fromValue(String value) => switch (value) {
    "ARCHIVE_TYPE_UNSPECIFIED" => .archiveTypeUnspecified,
    "DEB" => .deb,
    "DEB_SRC" => .debSrc,
    _ => throw ArgumentError(
      'Unknown OSPolicyResourceRepositoryResourceAptRepositoryArchiveTypeOsconfigV1alpha value: $value',
    ),
  };
}
