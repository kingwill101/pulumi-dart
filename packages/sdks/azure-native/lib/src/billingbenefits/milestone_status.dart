import 'package:pulumi/pulumi.dart' as pulumi;

/// Current status of the milestone
enum MilestoneStatus(@override final String wireValue)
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
  missed("Missed");

  static MilestoneStatus fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Scheduled" => .scheduled,
    "Active" => .active,
    "Pending" => .pending,
    "Failed" => .failed,
    "Completed" => .completed,
    "Canceled" => .canceled,
    "Removed" => .removed,
    "PendingSettlement" => .pendingSettlement,
    "Missed" => .missed,
    _ => throw ArgumentError('Unknown MilestoneStatus value: $value'),
  };
}
