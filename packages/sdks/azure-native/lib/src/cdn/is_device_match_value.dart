import 'package:pulumi/pulumi.dart' as pulumi;

enum IsDeviceMatchValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mobile("Mobile"),
  desktop("Desktop");

  static IsDeviceMatchValue fromValue(String value) => switch (value) {
    "Mobile" => .mobile,
    "Desktop" => .desktop,
    _ => throw ArgumentError('Unknown IsDeviceMatchValue value: $value'),
  };
}
