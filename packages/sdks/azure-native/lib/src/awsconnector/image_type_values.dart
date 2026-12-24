import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ImageTypeValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kernel("kernel"),
  machine("machine"),
  ramdisk("ramdisk");

  static ImageTypeValues fromValue(String value) => switch (value) {
    "kernel" => .kernel,
    "machine" => .machine,
    "ramdisk" => .ramdisk,
    _ => throw ArgumentError('Unknown ImageTypeValues value: $value'),
  };
}
