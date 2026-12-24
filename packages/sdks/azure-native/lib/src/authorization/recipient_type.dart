import 'package:pulumi/pulumi.dart' as pulumi;

/// The recipient type.
enum RecipientType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requestor("Requestor"),
  approver("Approver"),
  admin("Admin");

  static RecipientType fromValue(String value) => switch (value) {
    "Requestor" => .requestor,
    "Approver" => .approver,
    "Admin" => .admin,
    _ => throw ArgumentError('Unknown RecipientType value: $value'),
  };
}
