import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of Ethereum node.
enum EthereumDetailsNodeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nodeTypeUnspecified("NODE_TYPE_UNSPECIFIED"),
  light("LIGHT"),
  full("FULL"),
  archive("ARCHIVE");

  static EthereumDetailsNodeType fromValue(String value) => switch (value) {
    "NODE_TYPE_UNSPECIFIED" => .nodeTypeUnspecified,
    "LIGHT" => .light,
    "FULL" => .full,
    "ARCHIVE" => .archive,
    _ => throw ArgumentError('Unknown EthereumDetailsNodeType value: $value'),
  };
}
