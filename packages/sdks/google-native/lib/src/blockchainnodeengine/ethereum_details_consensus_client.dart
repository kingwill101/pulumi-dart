import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The consensus client.
enum EthereumDetailsConsensusClient(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  consensusClientUnspecified("CONSENSUS_CLIENT_UNSPECIFIED"),
  lighthouse("LIGHTHOUSE"),
  erigonEmbeddedConsensusLayer("ERIGON_EMBEDDED_CONSENSUS_LAYER");

  static EthereumDetailsConsensusClient fromValue(String value) =>
      switch (value) {
        "CONSENSUS_CLIENT_UNSPECIFIED" => .consensusClientUnspecified,
        "LIGHTHOUSE" => .lighthouse,
        "ERIGON_EMBEDDED_CONSENSUS_LAYER" => .erigonEmbeddedConsensusLayer,
        _ => throw ArgumentError(
          'Unknown EthereumDetailsConsensusClient value: $value',
        ),
      };
}
