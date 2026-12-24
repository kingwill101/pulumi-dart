import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of the connected registry resource that indicates the permissions of the registry.
enum ConnectedRegistryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReadWrite("ReadWrite"),
  valueReadOnly("ReadOnly"),
  valueRegistry("Registry"),
  valueMirror("Mirror");

  static ConnectedRegistryMode fromValue(String value) => switch (value) {
    "ReadWrite" => .valueReadWrite,
    "ReadOnly" => .valueReadOnly,
    "Registry" => .valueRegistry,
    "Mirror" => .valueMirror,
    _ => throw ArgumentError('Unknown ConnectedRegistryMode value: $value'),
  };
}
