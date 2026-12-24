import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed pipeline mode.
enum ManagedPipelineMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIntegrated("Integrated"),
  valueClassic("Classic");

  static ManagedPipelineMode fromValue(String value) => switch (value) {
    "Integrated" => .valueIntegrated,
    "Classic" => .valueClassic,
    _ => throw ArgumentError('Unknown ManagedPipelineMode value: $value'),
  };
}
