import 'package:pulumi/pulumi.dart' as pulumi;

/// A description of why the `status` has its value
enum StatusReason(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expired("Expired"),
  userRequested("UserRequested"),
  newerRequestInitiated("NewerRequestInitiated");

  static StatusReason fromValue(String value) => switch (value) {
    "Expired" => .expired,
    "UserRequested" => .userRequested,
    "NewerRequestInitiated" => .newerRequestInitiated,
    _ => throw ArgumentError('Unknown StatusReason value: $value'),
  };
}
