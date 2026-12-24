import 'package:pulumi/pulumi.dart' as pulumi;

/// Instance type for the service.
enum ServiceSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCosmosD4s("Cosmos.D4s"),
  valueCosmosD8s("Cosmos.D8s"),
  valueCosmosD16s("Cosmos.D16s");

  static ServiceSize fromValue(String value) => switch (value) {
    "Cosmos.D4s" => .valueCosmosD4s,
    "Cosmos.D8s" => .valueCosmosD8s,
    "Cosmos.D16s" => .valueCosmosD16s,
    _ => throw ArgumentError('Unknown ServiceSize value: $value'),
  };
}
