import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of sharing for this shared-reservation
enum ShareSettingsShareType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  directProjectsUnderSpecificFolders("DIRECT_PROJECTS_UNDER_SPECIFIC_FOLDERS"),
  local("LOCAL"),
  organization("ORGANIZATION"),
  shareTypeUnspecified("SHARE_TYPE_UNSPECIFIED"),
  specificProjects("SPECIFIC_PROJECTS");

  static ShareSettingsShareType fromValue(String value) => switch (value) {
    "DIRECT_PROJECTS_UNDER_SPECIFIC_FOLDERS" =>
      .directProjectsUnderSpecificFolders,
    "LOCAL" => .local,
    "ORGANIZATION" => .organization,
    "SHARE_TYPE_UNSPECIFIED" => .shareTypeUnspecified,
    "SPECIFIC_PROJECTS" => .specificProjects,
    _ => throw ArgumentError('Unknown ShareSettingsShareType value: $value'),
  };
}
