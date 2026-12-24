import 'package:pulumi/pulumi.dart' as pulumi;

/// Output data delivery mode enums.
enum OutputDeliveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readWriteMount("ReadWriteMount"),
  upload("Upload"),
  direct("Direct");

  static OutputDeliveryMode fromValue(String value) => switch (value) {
    "ReadWriteMount" => .readWriteMount,
    "Upload" => .upload,
    "Direct" => .direct,
    _ => throw ArgumentError('Unknown OutputDeliveryMode value: $value'),
  };
}
