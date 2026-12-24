import 'package:pulumi/pulumi.dart' as pulumi;

enum CompositeTypeStatusDeploymentmanagerV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknownStatus("UNKNOWN_STATUS"),
  deprecated("DEPRECATED"),
  experimental("EXPERIMENTAL"),
  supported("SUPPORTED");

  static CompositeTypeStatusDeploymentmanagerV2beta fromValue(String value) =>
      switch (value) {
        "UNKNOWN_STATUS" => .unknownStatus,
        "DEPRECATED" => .deprecated,
        "EXPERIMENTAL" => .experimental,
        "SUPPORTED" => .supported,
        _ => throw ArgumentError(
          'Unknown CompositeTypeStatusDeploymentmanagerV2beta value: $value',
        ),
      };
}
