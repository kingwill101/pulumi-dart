import 'package:pulumi/pulumi.dart' as pulumi;

enum ManagedPEStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inactive("Inactive"),
  active("Active"),
  notApplicable("NotApplicable");

  static ManagedPEStatus fromValue(String value) => switch (value) {
    "Inactive" => .inactive,
    "Active" => .active,
    "NotApplicable" => .notApplicable,
    _ => throw ArgumentError('Unknown ManagedPEStatus value: $value'),
  };
}
