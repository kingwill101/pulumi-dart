import 'package:pulumi/pulumi.dart' as pulumi;

/// CPU overcommit.
enum NodeTemplateCpuOvercommitTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cpuOvercommitTypeUnspecified("CPU_OVERCOMMIT_TYPE_UNSPECIFIED"),
  enabled("ENABLED"),
  none("NONE");

  static NodeTemplateCpuOvercommitTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "CPU_OVERCOMMIT_TYPE_UNSPECIFIED" => .cpuOvercommitTypeUnspecified,
        "ENABLED" => .enabled,
        "NONE" => .none,
        _ => throw ArgumentError(
          'Unknown NodeTemplateCpuOvercommitTypeComputeBeta value: $value',
        ),
      };
}
