import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU.
enum WorkspaceSkuNameEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueStandard("Standard"),
  valuePremium("Premium"),
  valuePerNode("PerNode"),
  valuePerGB2018("PerGB2018"),
  valueStandalone("Standalone"),
  valueCapacityReservation("CapacityReservation"),
  valueLACluster("LACluster");

  static WorkspaceSkuNameEnum fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "PerNode" => .valuePerNode,
    "PerGB2018" => .valuePerGB2018,
    "Standalone" => .valueStandalone,
    "CapacityReservation" => .valueCapacityReservation,
    "LACluster" => .valueLACluster,
    _ => throw ArgumentError('Unknown WorkspaceSkuNameEnum value: $value'),
  };
}
