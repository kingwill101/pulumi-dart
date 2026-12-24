import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The execution client
enum EthereumDetailsExecutionClient(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  executionClientUnspecified("EXECUTION_CLIENT_UNSPECIFIED"),
  geth("GETH"),
  erigon("ERIGON");

  static EthereumDetailsExecutionClient fromValue(String value) =>
      switch (value) {
        "EXECUTION_CLIENT_UNSPECIFIED" => .executionClientUnspecified,
        "GETH" => .geth,
        "ERIGON" => .erigon,
        _ => throw ArgumentError(
          'Unknown EthereumDetailsExecutionClient value: $value',
        ),
      };
}
