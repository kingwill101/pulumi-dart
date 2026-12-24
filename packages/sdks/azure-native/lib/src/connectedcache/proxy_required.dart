import 'package:pulumi/pulumi.dart' as pulumi;

/// Cache node resource requires a proxy
enum ProxyRequired(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  required("Required");

  static ProxyRequired fromValue(String value) => switch (value) {
    "None" => .none,
    "Required" => .required,
    _ => throw ArgumentError('Unknown ProxyRequired value: $value'),
  };
}
