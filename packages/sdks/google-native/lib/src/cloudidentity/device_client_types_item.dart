import 'package:pulumi/pulumi.dart' as pulumi;

enum DeviceClientTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clientTypeUnspecified("CLIENT_TYPE_UNSPECIFIED"),
  driveFs("DRIVE_FS"),
  fundamental("FUNDAMENTAL"),
  endpointVerification("ENDPOINT_VERIFICATION"),
  windowsAdvanced("WINDOWS_ADVANCED"),
  googleCredentialsProviderForWindows(
    "GOOGLE_CREDENTIALS_PROVIDER_FOR_WINDOWS",
  );

  static DeviceClientTypesItem fromValue(String value) => switch (value) {
    "CLIENT_TYPE_UNSPECIFIED" => .clientTypeUnspecified,
    "DRIVE_FS" => .driveFs,
    "FUNDAMENTAL" => .fundamental,
    "ENDPOINT_VERIFICATION" => .endpointVerification,
    "WINDOWS_ADVANCED" => .windowsAdvanced,
    "GOOGLE_CREDENTIALS_PROVIDER_FOR_WINDOWS" =>
      .googleCredentialsProviderForWindows,
    _ => throw ArgumentError('Unknown DeviceClientTypesItem value: $value'),
  };
}
