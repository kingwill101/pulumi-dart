import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed application deployment mode.
enum DeploymentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueIncremental("Incremental"),
  valueComplete("Complete");

  static DeploymentMode fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Incremental" => .valueIncremental,
    "Complete" => .valueComplete,
    _ => throw ArgumentError('Unknown DeploymentMode value: $value'),
  };
}
