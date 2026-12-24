import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of workbook. Choices are user and shared.
enum OrchestratorKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueKubernetes("Kubernetes");

  static OrchestratorKind fromValue(String value) => switch (value) {
    "Kubernetes" => .valueKubernetes,
    _ => throw ArgumentError('Unknown OrchestratorKind value: $value'),
  };
}
