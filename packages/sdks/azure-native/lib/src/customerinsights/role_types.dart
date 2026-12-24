import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of roles.
enum RoleTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdmin("Admin"),
  valueReader("Reader"),
  valueManageAdmin("ManageAdmin"),
  valueManageReader("ManageReader"),
  valueDataAdmin("DataAdmin"),
  valueDataReader("DataReader");

  static RoleTypes fromValue(String value) => switch (value) {
    "Admin" => .valueAdmin,
    "Reader" => .valueReader,
    "ManageAdmin" => .valueManageAdmin,
    "ManageReader" => .valueManageReader,
    "DataAdmin" => .valueDataAdmin,
    "DataReader" => .valueDataReader,
    _ => throw ArgumentError('Unknown RoleTypes value: $value'),
  };
}
