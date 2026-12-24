import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify if you want your trail to log read-only events, write-only events, or all. For example, the EC2 GetConsoleOutput is a read-only API operation and RunInstances is a write-only API operation.
enum EventSelectorReadWriteType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("All"),
  readOnly("ReadOnly"),
  writeOnly("WriteOnly");

  static EventSelectorReadWriteType fromValue(String value) => switch (value) {
    "All" => .all,
    "ReadOnly" => .readOnly,
    "WriteOnly" => .writeOnly,
    _ => throw ArgumentError(
      'Unknown EventSelectorReadWriteType value: $value',
    ),
  };
}
