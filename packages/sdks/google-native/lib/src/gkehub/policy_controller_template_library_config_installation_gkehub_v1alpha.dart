import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures the manner in which the template library is installed on the cluster.
enum PolicyControllerTemplateLibraryConfigInstallationGkehubV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  installationUnspecified("INSTALLATION_UNSPECIFIED"),
  notInstalled("NOT_INSTALLED"),
  all("ALL");

  static PolicyControllerTemplateLibraryConfigInstallationGkehubV1alpha
  fromValue(String value) => switch (value) {
    "INSTALLATION_UNSPECIFIED" => .installationUnspecified,
    "NOT_INSTALLED" => .notInstalled,
    "ALL" => .all,
    _ => throw ArgumentError(
      'Unknown PolicyControllerTemplateLibraryConfigInstallationGkehubV1alpha value: $value',
    ),
  };
}
