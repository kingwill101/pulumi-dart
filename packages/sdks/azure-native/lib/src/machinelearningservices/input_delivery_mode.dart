import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine the input data delivery mode.
enum InputDeliveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readOnlyMount("ReadOnlyMount"),
  readWriteMount("ReadWriteMount"),
  download("Download"),
  direct("Direct"),
  evalMount("EvalMount"),
  evalDownload("EvalDownload");

  static InputDeliveryMode fromValue(String value) => switch (value) {
    "ReadOnlyMount" => .readOnlyMount,
    "ReadWriteMount" => .readWriteMount,
    "Download" => .download,
    "Direct" => .direct,
    "EvalMount" => .evalMount,
    "EvalDownload" => .evalDownload,
    _ => throw ArgumentError('Unknown InputDeliveryMode value: $value'),
  };
}
