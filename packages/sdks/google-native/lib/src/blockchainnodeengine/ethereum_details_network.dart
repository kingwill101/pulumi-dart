import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The Ethereum environment being accessed.
enum EthereumDetailsNetwork(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  networkUnspecified("NETWORK_UNSPECIFIED"),
  mainnet("MAINNET"),
  testnetGoerliPrater("TESTNET_GOERLI_PRATER"),
  testnetSepolia("TESTNET_SEPOLIA"),
  testnetHolesky("TESTNET_HOLESKY");

  static EthereumDetailsNetwork fromValue(String value) => switch (value) {
    "NETWORK_UNSPECIFIED" => .networkUnspecified,
    "MAINNET" => .mainnet,
    "TESTNET_GOERLI_PRATER" => .testnetGoerliPrater,
    "TESTNET_SEPOLIA" => .testnetSepolia,
    "TESTNET_HOLESKY" => .testnetHolesky,
    _ => throw ArgumentError('Unknown EthereumDetailsNetwork value: $value'),
  };
}
