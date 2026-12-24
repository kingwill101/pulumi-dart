import 'package:pulumi/pulumi.dart' as pulumi;

/// The consistency level specifies how many Cassandra servers must respond to a read request before returning data to the client application. Cassandra checks the specified number of Cassandra servers for data to satisfy the read request. Must be one of cassandraSourceReadConsistencyLevels. The default value is 'ONE'. It is case-insensitive.
enum CassandraSourceReadConsistencyLevels(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLL("ALL"),
  eACHQUORUM("EACH_QUORUM"),
  qUORUM("QUORUM"),
  lOCALQUORUM("LOCAL_QUORUM"),
  oNE("ONE"),
  tWO("TWO"),
  tHREE("THREE"),
  lOCALONE("LOCAL_ONE"),
  sERIAL("SERIAL"),
  lOCALSERIAL("LOCAL_SERIAL");

  static CassandraSourceReadConsistencyLevels fromValue(String value) =>
      switch (value) {
        "ALL" => .aLL,
        "EACH_QUORUM" => .eACHQUORUM,
        "QUORUM" => .qUORUM,
        "LOCAL_QUORUM" => .lOCALQUORUM,
        "ONE" => .oNE,
        "TWO" => .tWO,
        "THREE" => .tHREE,
        "LOCAL_ONE" => .lOCALONE,
        "SERIAL" => .sERIAL,
        "LOCAL_SERIAL" => .lOCALSERIAL,
        _ => throw ArgumentError(
          'Unknown CassandraSourceReadConsistencyLevels value: $value',
        ),
      };
}
