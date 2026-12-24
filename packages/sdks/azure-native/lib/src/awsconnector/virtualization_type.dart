import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum VirtualizationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hvm("hvm"),
  paravirtual("paravirtual");

  static VirtualizationType fromValue(String value) => switch (value) {
    "hvm" => .hvm,
    "paravirtual" => .paravirtual,
    _ => throw ArgumentError('Unknown VirtualizationType value: $value'),
  };
}
