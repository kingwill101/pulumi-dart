import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum GraphQLApiType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gRAPHQL("GRAPHQL"),
  mERGED("MERGED");

  static GraphQLApiType fromValue(String value) => switch (value) {
    "GRAPHQL" => .gRAPHQL,
    "MERGED" => .mERGED,
    _ => throw ArgumentError('Unknown GraphQLApiType value: $value'),
  };
}
