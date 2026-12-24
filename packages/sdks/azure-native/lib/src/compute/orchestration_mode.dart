import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the orchestration mode for the virtual machine scale set.
enum OrchestrationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  uniform("Uniform"),
  flexible("Flexible");

  static OrchestrationMode fromValue(String value) => switch (value) {
    "Uniform" => .uniform,
    "Flexible" => .flexible,
    _ => throw ArgumentError('Unknown OrchestrationMode value: $value'),
  };
}
