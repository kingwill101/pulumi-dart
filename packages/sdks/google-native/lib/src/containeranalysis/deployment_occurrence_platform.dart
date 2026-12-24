import 'package:pulumi/pulumi.dart' as pulumi;

/// Platform hosting this deployment.
enum DeploymentOccurrencePlatform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  platformUnspecified("PLATFORM_UNSPECIFIED"),
  gke("GKE"),
  flex("FLEX"),
  custom("CUSTOM");

  static DeploymentOccurrencePlatform fromValue(String value) =>
      switch (value) {
        "PLATFORM_UNSPECIFIED" => .platformUnspecified,
        "GKE" => .gke,
        "FLEX" => .flex,
        "CUSTOM" => .custom,
        _ => throw ArgumentError(
          'Unknown DeploymentOccurrencePlatform value: $value',
        ),
      };
}
