import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the current status of the Milestone.
enum MaccMilestoneStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  scheduled("Scheduled"),
  active("Active"),
  pending("Pending"),
  failed("Failed"),
  completed("Completed"),
  canceled("Canceled"),
  removed("Removed"),
  pendingSettlement("PendingSettlement"),
  shortfallCharged("ShortfallCharged"),
  shortfallWaived("ShortfallWaived");

  static MaccMilestoneStatus fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Scheduled" => .scheduled,
    "Active" => .active,
    "Pending" => .pending,
    "Failed" => .failed,
    "Completed" => .completed,
    "Canceled" => .canceled,
    "Removed" => .removed,
    "PendingSettlement" => .pendingSettlement,
    "ShortfallCharged" => .shortfallCharged,
    "ShortfallWaived" => .shortfallWaived,
    _ => throw ArgumentError('Unknown MaccMilestoneStatus value: $value'),
  };
}
