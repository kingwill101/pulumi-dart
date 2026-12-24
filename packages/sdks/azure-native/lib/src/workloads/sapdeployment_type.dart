import 'package:pulumi/pulumi.dart' as pulumi;

/// The deployment type. Eg: SingleServer/ThreeTier
enum SAPDeploymentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  singleServer("SingleServer"),
  threeTier("ThreeTier");

  static SAPDeploymentType fromValue(String value) => switch (value) {
    "SingleServer" => .singleServer,
    "ThreeTier" => .threeTier,
    _ => throw ArgumentError('Unknown SAPDeploymentType value: $value'),
  };
}
