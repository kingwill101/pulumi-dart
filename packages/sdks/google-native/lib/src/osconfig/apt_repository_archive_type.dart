import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of archive files in this repository. The default behavior is DEB.
enum AptRepositoryArchiveType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  archiveTypeUnspecified("ARCHIVE_TYPE_UNSPECIFIED"),
  deb("DEB"),
  debSrc("DEB_SRC");

  static AptRepositoryArchiveType fromValue(String value) => switch (value) {
    "ARCHIVE_TYPE_UNSPECIFIED" => .archiveTypeUnspecified,
    "DEB" => .deb,
    "DEB_SRC" => .debSrc,
    _ => throw ArgumentError('Unknown AptRepositoryArchiveType value: $value'),
  };
}
