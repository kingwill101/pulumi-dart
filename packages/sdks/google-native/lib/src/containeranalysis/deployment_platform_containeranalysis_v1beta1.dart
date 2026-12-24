import 'package:pulumi/pulumi.dart' as pulumi;

/// Platform hosting this deployment.
enum DeploymentPlatformContaineranalysisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  platformUnspecified("PLATFORM_UNSPECIFIED"),
  gke("GKE"),
  flex("FLEX"),
  custom("CUSTOM");

  static DeploymentPlatformContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "PLATFORM_UNSPECIFIED" => .platformUnspecified,
        "GKE" => .gke,
        "FLEX" => .flex,
        "CUSTOM" => .custom,
        _ => throw ArgumentError(
          'Unknown DeploymentPlatformContaineranalysisV1beta1 value: $value',
        ),
      };
}
