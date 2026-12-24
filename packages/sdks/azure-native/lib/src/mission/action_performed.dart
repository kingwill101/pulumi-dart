import 'package:pulumi/pulumi.dart' as pulumi;

/// Action Performed by approver
enum ActionPerformed(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approved("Approved"),
  rejected("Rejected");

  static ActionPerformed fromValue(String value) => switch (value) {
    "Approved" => .approved,
    "Rejected" => .rejected,
    _ => throw ArgumentError('Unknown ActionPerformed value: $value'),
  };
}
