import 'package:pulumi/pulumi.dart' as pulumi;

/// This field is required to be implemented by the Resource Provider if the service has more than one tier.
enum PostgresInstanceSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHyperscale("Hyperscale");

  static PostgresInstanceSkuTier fromValue(String value) => switch (value) {
    "Hyperscale" => .valueHyperscale,
    _ => throw ArgumentError('Unknown PostgresInstanceSkuTier value: $value'),
  };
}
