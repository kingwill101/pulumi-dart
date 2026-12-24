import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU of the GPU resource.
enum GpuSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueK80("K80"),
  valueP100("P100"),
  valueV100("V100");

  static GpuSku fromValue(String value) => switch (value) {
    "K80" => .valueK80,
    "P100" => .valueP100,
    "V100" => .valueV100,
    _ => throw ArgumentError('Unknown GpuSku value: $value'),
  };
}
