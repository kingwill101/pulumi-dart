import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the current status of the MACC.
enum MaccStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  scheduled("Scheduled"),
  active("Active"),
  pending("Pending"),
  failed("Failed"),
  canceled("Canceled"),
  completed("Completed"),
  stopped("Stopped"),
  pendingSettlement("PendingSettlement"),
  shortfallCharged("ShortfallCharged"),
  shortfallWaived("ShortfallWaived");

  static MaccStatus fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Scheduled" => .scheduled,
    "Active" => .active,
    "Pending" => .pending,
    "Failed" => .failed,
    "Canceled" => .canceled,
    "Completed" => .completed,
    "Stopped" => .stopped,
    "PendingSettlement" => .pendingSettlement,
    "ShortfallCharged" => .shortfallCharged,
    "ShortfallWaived" => .shortfallWaived,
    _ => throw ArgumentError('Unknown MaccStatus value: $value'),
  };
}
