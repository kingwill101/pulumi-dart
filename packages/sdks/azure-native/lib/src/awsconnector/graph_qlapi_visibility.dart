import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum GraphQLApiVisibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gLOBAL("GLOBAL"),
  pRIVATE("PRIVATE");

  static GraphQLApiVisibility fromValue(String value) => switch (value) {
    "GLOBAL" => .gLOBAL,
    "PRIVATE" => .pRIVATE,
    _ => throw ArgumentError('Unknown GraphQLApiVisibility value: $value'),
  };
}
