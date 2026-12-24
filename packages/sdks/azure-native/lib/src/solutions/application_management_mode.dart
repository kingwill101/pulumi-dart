import 'package:pulumi/pulumi.dart' as pulumi;

/// The managed application management mode.
enum ApplicationManagementMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueUnmanaged("Unmanaged"),
  valueManaged("Managed");

  static ApplicationManagementMode fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Unmanaged" => .valueUnmanaged,
    "Managed" => .valueManaged,
    _ => throw ArgumentError('Unknown ApplicationManagementMode value: $value'),
  };
}
