import 'package:pulumi/pulumi.dart' as pulumi;

/// The install_spec represents the intended state specified by the latest request that mutated install_spec in the feature spec, not the lifecycle state of the feature observed by the Hub feature controller that is reported in the feature state.
enum PolicyControllerHubConfigInstallSpecGkehubV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  installSpecUnspecified("INSTALL_SPEC_UNSPECIFIED"),
  installSpecNotInstalled("INSTALL_SPEC_NOT_INSTALLED"),
  installSpecEnabled("INSTALL_SPEC_ENABLED"),
  installSpecSuspended("INSTALL_SPEC_SUSPENDED"),
  installSpecDetached("INSTALL_SPEC_DETACHED");

  static PolicyControllerHubConfigInstallSpecGkehubV1alpha fromValue(
    String value,
  ) => switch (value) {
    "INSTALL_SPEC_UNSPECIFIED" => .installSpecUnspecified,
    "INSTALL_SPEC_NOT_INSTALLED" => .installSpecNotInstalled,
    "INSTALL_SPEC_ENABLED" => .installSpecEnabled,
    "INSTALL_SPEC_SUSPENDED" => .installSpecSuspended,
    "INSTALL_SPEC_DETACHED" => .installSpecDetached,
    _ => throw ArgumentError(
      'Unknown PolicyControllerHubConfigInstallSpecGkehubV1alpha value: $value',
    ),
  };
}
