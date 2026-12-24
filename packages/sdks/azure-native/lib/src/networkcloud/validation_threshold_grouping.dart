import 'package:pulumi/pulumi.dart' as pulumi;

/// Selection of how the type evaluation is applied to the cluster calculation.
enum ValidationThresholdGrouping(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePerCluster("PerCluster"),
  valuePerRack("PerRack");

  static ValidationThresholdGrouping fromValue(String value) => switch (value) {
    "PerCluster" => .valuePerCluster,
    "PerRack" => .valuePerRack,
    _ => throw ArgumentError(
      'Unknown ValidationThresholdGrouping value: $value',
    ),
  };
}
