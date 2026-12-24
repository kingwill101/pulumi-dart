import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The blockchain type of the node.
enum BlockchainNodeBlockchainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  blockchainTypeUnspecified("BLOCKCHAIN_TYPE_UNSPECIFIED"),
  ethereum("ETHEREUM");

  static BlockchainNodeBlockchainType fromValue(String value) =>
      switch (value) {
        "BLOCKCHAIN_TYPE_UNSPECIFIED" => .blockchainTypeUnspecified,
        "ETHEREUM" => .ethereum,
        _ => throw ArgumentError(
          'Unknown BlockchainNodeBlockchainType value: $value',
        ),
      };
}
