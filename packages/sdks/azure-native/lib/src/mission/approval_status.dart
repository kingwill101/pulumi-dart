import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the approval. Uses ApprovalStatus enum.
enum ApprovalStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approved("Approved"),
  rejected("Rejected"),
  pending("Pending"),
  deleted("Deleted"),
  expired("Expired");

  static ApprovalStatus fromValue(String value) => switch (value) {
    "Approved" => .approved,
    "Rejected" => .rejected,
    "Pending" => .pending,
    "Deleted" => .deleted,
    "Expired" => .expired,
    _ => throw ArgumentError('Unknown ApprovalStatus value: $value'),
  };
}
