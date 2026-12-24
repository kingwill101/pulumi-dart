import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DomainProcessingStatusType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  creating("Creating"),
  deleting("Deleting"),
  isolated("Isolated"),
  modifying("Modifying"),
  updatingServiceSoftware("UpdatingServiceSoftware"),
  upgradingEngineVersion("UpgradingEngineVersion");

  static DomainProcessingStatusType fromValue(String value) => switch (value) {
    "Active" => .active,
    "Creating" => .creating,
    "Deleting" => .deleting,
    "Isolated" => .isolated,
    "Modifying" => .modifying,
    "UpdatingServiceSoftware" => .updatingServiceSoftware,
    "UpgradingEngineVersion" => .upgradingEngineVersion,
    _ => throw ArgumentError(
      'Unknown DomainProcessingStatusType value: $value',
    ),
  };
}
