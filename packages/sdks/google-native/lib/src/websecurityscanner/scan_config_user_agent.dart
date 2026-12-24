import 'package:pulumi/pulumi.dart' as pulumi;

/// The user agent used during scanning.
enum ScanConfigUserAgent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userAgentUnspecified("USER_AGENT_UNSPECIFIED"),
  chromeLinux("CHROME_LINUX"),
  chromeAndroid("CHROME_ANDROID"),
  safariIphone("SAFARI_IPHONE");

  static ScanConfigUserAgent fromValue(String value) => switch (value) {
    "USER_AGENT_UNSPECIFIED" => .userAgentUnspecified,
    "CHROME_LINUX" => .chromeLinux,
    "CHROME_ANDROID" => .chromeAndroid,
    "SAFARI_IPHONE" => .safariIphone,
    _ => throw ArgumentError('Unknown ScanConfigUserAgent value: $value'),
  };
}
