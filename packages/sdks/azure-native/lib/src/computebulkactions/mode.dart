import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mode that ProxyAgent will execute on. Warning: this property has been deprecated, please specify 'mode' under particular hostendpoint setting.
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  audit("Audit"),
  enforce("Enforce");

  static Mode fromValue(String value) => switch (value) {
    "Audit" => .audit,
    "Enforce" => .enforce,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
