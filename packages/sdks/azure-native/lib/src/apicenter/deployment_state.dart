import 'package:pulumi/pulumi.dart' as pulumi;

/// State of API deployment.
enum DeploymentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("active"),
  inactive("inactive");

  static DeploymentState fromValue(String value) => switch (value) {
    "active" => .active,
    "inactive" => .inactive,
    _ => throw ArgumentError('Unknown DeploymentState value: $value'),
  };
}
