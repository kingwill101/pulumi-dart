import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL image sku.
enum SqlVmGroupImageSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  developer("Developer"),
  enterprise("Enterprise");

  static SqlVmGroupImageSku fromValue(String value) => switch (value) {
    "Developer" => .developer,
    "Enterprise" => .enterprise,
    _ => throw ArgumentError('Unknown SqlVmGroupImageSku value: $value'),
  };
}
