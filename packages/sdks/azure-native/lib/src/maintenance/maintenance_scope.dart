import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets maintenanceScope of the configuration
enum MaintenanceScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  host("Host"),
  resource("Resource"),
  oSImage("OSImage"),
  extension("Extension"),
  inGuestPatch("InGuestPatch"),
  sQLDB("SQLDB"),
  sQLManagedInstance("SQLManagedInstance");

  static MaintenanceScope fromValue(String value) => switch (value) {
    "Host" => .host,
    "Resource" => .resource,
    "OSImage" => .oSImage,
    "Extension" => .extension,
    "InGuestPatch" => .inGuestPatch,
    "SQLDB" => .sQLDB,
    "SQLManagedInstance" => .sQLManagedInstance,
    _ => throw ArgumentError('Unknown MaintenanceScope value: $value'),
  };
}
