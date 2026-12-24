import 'package:pulumi/pulumi.dart' as pulumi;

enum ExportData(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rawEvents("RawEvents");

  static ExportData fromValue(String value) => switch (value) {
    "RawEvents" => .rawEvents,
    _ => throw ArgumentError('Unknown ExportData value: $value'),
  };
}
