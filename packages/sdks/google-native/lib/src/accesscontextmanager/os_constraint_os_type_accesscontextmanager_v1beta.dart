import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The allowed OS type.
enum OsConstraintOsTypeAccesscontextmanagerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  osUnspecified("OS_UNSPECIFIED"),
  desktopMac("DESKTOP_MAC"),
  desktopWindows("DESKTOP_WINDOWS"),
  desktopLinux("DESKTOP_LINUX"),
  desktopChromeOs("DESKTOP_CHROME_OS"),
  android("ANDROID"),
  ios("IOS");

  static OsConstraintOsTypeAccesscontextmanagerV1beta fromValue(String value) =>
      switch (value) {
        "OS_UNSPECIFIED" => .osUnspecified,
        "DESKTOP_MAC" => .desktopMac,
        "DESKTOP_WINDOWS" => .desktopWindows,
        "DESKTOP_LINUX" => .desktopLinux,
        "DESKTOP_CHROME_OS" => .desktopChromeOs,
        "ANDROID" => .android,
        "IOS" => .ios,
        _ => throw ArgumentError(
          'Unknown OsConstraintOsTypeAccesscontextmanagerV1beta value: $value',
        ),
      };
}
