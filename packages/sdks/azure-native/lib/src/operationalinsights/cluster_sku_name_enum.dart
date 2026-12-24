import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU (tier) of a cluster.
enum ClusterSkuNameEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCapacityReservation("CapacityReservation");

  static ClusterSkuNameEnum fromValue(String value) => switch (value) {
    "CapacityReservation" => .valueCapacityReservation,
    _ => throw ArgumentError('Unknown ClusterSkuNameEnum value: $value'),
  };
}
