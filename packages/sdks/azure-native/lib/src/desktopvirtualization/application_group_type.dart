import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource Type of ApplicationGroup.
enum ApplicationGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRemoteApp("RemoteApp"),
  valueDesktop("Desktop");

  static ApplicationGroupType fromValue(String value) => switch (value) {
    "RemoteApp" => .valueRemoteApp,
    "Desktop" => .valueDesktop,
    _ => throw ArgumentError('Unknown ApplicationGroupType value: $value'),
  };
}
