import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of sharing for this shared-reservation
enum ShareSettingsShareTypeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  local("LOCAL"),
  organization("ORGANIZATION"),
  shareTypeUnspecified("SHARE_TYPE_UNSPECIFIED"),
  specificProjects("SPECIFIC_PROJECTS");

  static ShareSettingsShareTypeComputeV1 fromValue(String value) =>
      switch (value) {
        "LOCAL" => .local,
        "ORGANIZATION" => .organization,
        "SHARE_TYPE_UNSPECIFIED" => .shareTypeUnspecified,
        "SPECIFIC_PROJECTS" => .specificProjects,
        _ => throw ArgumentError(
          'Unknown ShareSettingsShareTypeComputeV1 value: $value',
        ),
      };
}
