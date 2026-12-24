import 'package:pulumi/pulumi.dart' as pulumi;

enum DeploymentFailureAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rOLLBACK("ROLLBACK"),
  sTOP("STOP");

  static DeploymentFailureAction fromValue(String value) => switch (value) {
    "ROLLBACK" => .rOLLBACK,
    "STOP" => .sTOP,
    _ => throw ArgumentError('Unknown DeploymentFailureAction value: $value'),
  };
}
