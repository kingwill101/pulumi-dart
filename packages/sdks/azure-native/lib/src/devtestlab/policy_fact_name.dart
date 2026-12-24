import 'package:pulumi/pulumi.dart' as pulumi;

/// The fact name of the policy (e.g. LabVmCount, LabVmSize, MaxVmsAllowedPerLab, etc.
enum PolicyFactName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userOwnedLabVmCount("UserOwnedLabVmCount"),
  userOwnedLabPremiumVmCount("UserOwnedLabPremiumVmCount"),
  labVmCount("LabVmCount"),
  labPremiumVmCount("LabPremiumVmCount"),
  labVmSize("LabVmSize"),
  galleryImage("GalleryImage"),
  userOwnedLabVmCountInSubnet("UserOwnedLabVmCountInSubnet"),
  labTargetCost("LabTargetCost"),
  environmentTemplate("EnvironmentTemplate"),
  scheduleEditPermission("ScheduleEditPermission");

  static PolicyFactName fromValue(String value) => switch (value) {
    "UserOwnedLabVmCount" => .userOwnedLabVmCount,
    "UserOwnedLabPremiumVmCount" => .userOwnedLabPremiumVmCount,
    "LabVmCount" => .labVmCount,
    "LabPremiumVmCount" => .labPremiumVmCount,
    "LabVmSize" => .labVmSize,
    "GalleryImage" => .galleryImage,
    "UserOwnedLabVmCountInSubnet" => .userOwnedLabVmCountInSubnet,
    "LabTargetCost" => .labTargetCost,
    "EnvironmentTemplate" => .environmentTemplate,
    "ScheduleEditPermission" => .scheduleEditPermission,
    _ => throw ArgumentError('Unknown PolicyFactName value: $value'),
  };
}
