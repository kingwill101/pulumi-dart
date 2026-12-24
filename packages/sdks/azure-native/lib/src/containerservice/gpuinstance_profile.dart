import 'package:pulumi/pulumi.dart' as pulumi;

/// GPUInstanceProfile to be used to specify GPU MIG instance profile for supported GPU VM SKU.
enum GPUInstanceProfile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMIG1g("MIG1g"),
  valueMIG2g("MIG2g"),
  valueMIG3g("MIG3g"),
  valueMIG4g("MIG4g"),
  valueMIG7g("MIG7g");

  static GPUInstanceProfile fromValue(String value) => switch (value) {
    "MIG1g" => .valueMIG1g,
    "MIG2g" => .valueMIG2g,
    "MIG3g" => .valueMIG3g,
    "MIG4g" => .valueMIG4g,
    "MIG7g" => .valueMIG7g,
    _ => throw ArgumentError('Unknown GPUInstanceProfile value: $value'),
  };
}
