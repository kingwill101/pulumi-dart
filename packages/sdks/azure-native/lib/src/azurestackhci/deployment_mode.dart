import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment mode to trigger job.
enum DeploymentMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  validate("Validate"),
  deploy("Deploy");

  static DeploymentMode fromValue(String value) => switch (value) {
    "Validate" => .validate,
    "Deploy" => .deploy,
    _ => throw ArgumentError('Unknown DeploymentMode value: $value'),
  };
}
