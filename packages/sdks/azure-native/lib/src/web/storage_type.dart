import 'package:pulumi/pulumi.dart' as pulumi;

enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocalNode("LocalNode"),
  valueNetworkFileSystem("NetworkFileSystem");

  static StorageType fromValue(String value) => switch (value) {
    "LocalNode" => .valueLocalNode,
    "NetworkFileSystem" => .valueNetworkFileSystem,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
