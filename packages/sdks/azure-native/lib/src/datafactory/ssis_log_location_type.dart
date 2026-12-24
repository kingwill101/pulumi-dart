import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of SSIS log location.
enum SsisLogLocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  file("File");

  static SsisLogLocationType fromValue(String value) => switch (value) {
    "File" => .file,
    _ => throw ArgumentError('Unknown SsisLogLocationType value: $value'),
  };
}
