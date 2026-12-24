import 'package:pulumi/pulumi.dart' as pulumi;

/// This property allows you to specify the type of the OS that is included in the disk if creating a VM from user-image or a specialized VHD. Possible values are: **Windows,** **Linux.**
enum OperatingSystemTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OperatingSystemTypes fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OperatingSystemTypes value: $value'),
  };
}
