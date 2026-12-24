import 'package:pulumi/pulumi.dart' as pulumi;

/// Current status of the free services
enum FreeServicesStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  pending("Pending"),
  active("Active"),
  canceled("Canceled"),
  completed("Completed");

  static FreeServicesStatus fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Pending" => .pending,
    "Active" => .active,
    "Canceled" => .canceled,
    "Completed" => .completed,
    _ => throw ArgumentError('Unknown FreeServicesStatus value: $value'),
  };
}
