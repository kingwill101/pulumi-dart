import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the status of private endpoints for this connection: 'Inactive', 'Active', or 'NotApplicable'.
enum ManagedPEStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInactive("Inactive"),
  valueActive("Active"),
  valueNotApplicable("NotApplicable");

  static ManagedPEStatus fromValue(String value) => switch (value) {
    "Inactive" => .valueInactive,
    "Active" => .valueActive,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown ManagedPEStatus value: $value'),
  };
}
