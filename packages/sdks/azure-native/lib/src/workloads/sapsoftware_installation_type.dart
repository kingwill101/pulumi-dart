import 'package:pulumi/pulumi.dart' as pulumi;

/// The SAP software installation type.
enum SAPSoftwareInstallationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceInitiated("ServiceInitiated"),
  sAPInstallWithoutOSConfig("SAPInstallWithoutOSConfig"),
  external("External");

  static SAPSoftwareInstallationType fromValue(String value) => switch (value) {
    "ServiceInitiated" => .serviceInitiated,
    "SAPInstallWithoutOSConfig" => .sAPInstallWithoutOSConfig,
    "External" => .external,
    _ => throw ArgumentError(
      'Unknown SAPSoftwareInstallationType value: $value',
    ),
  };
}
