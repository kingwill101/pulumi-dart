import 'package:pulumi/pulumi.dart' as pulumi;

/// Give access for `Read`, `Write` and `ReadWrite` access level.
enum StateStoreResourceDefinitionMethods(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  read("Read"),
  write("Write"),
  readWrite("ReadWrite");

  static StateStoreResourceDefinitionMethods fromValue(String value) =>
      switch (value) {
        "Read" => .read,
        "Write" => .write,
        "ReadWrite" => .readWrite,
        _ => throw ArgumentError(
          'Unknown StateStoreResourceDefinitionMethods value: $value',
        ),
      };
}
