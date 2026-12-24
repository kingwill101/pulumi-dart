import 'package:pulumi/pulumi.dart' as pulumi;

/// The host caching of the disk. Valid values are 'None', 'ReadOnly', and 'ReadWrite'
enum HostCaching(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueReadOnly("ReadOnly"),
  valueReadWrite("ReadWrite");

  static HostCaching fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "ReadOnly" => .valueReadOnly,
    "ReadWrite" => .valueReadWrite,
    _ => throw ArgumentError('Unknown HostCaching value: $value'),
  };
}
