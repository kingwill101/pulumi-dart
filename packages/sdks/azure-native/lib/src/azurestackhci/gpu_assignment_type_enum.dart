import 'package:pulumi/pulumi.dart' as pulumi;

/// GPU assignment type
enum GpuAssignmentTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gpuDDA("GpuDDA"),
  gpuP("GpuP");

  static GpuAssignmentTypeEnum fromValue(String value) => switch (value) {
    "GpuDDA" => .gpuDDA,
    "GpuP" => .gpuP,
    _ => throw ArgumentError('Unknown GpuAssignmentTypeEnum value: $value'),
  };
}
