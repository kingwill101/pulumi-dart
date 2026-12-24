import 'package:pulumi/pulumi.dart' as pulumi;

/// Unit of the metric ex: Bytes, Percentage, Count, Seconds, Milliseconds, Bytes/Second, Count/Second, etc.., Other
enum MetricUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  byteSeconds("ByteSeconds"),
  bytes("Bytes"),
  bytesPerSecond("BytesPerSecond"),
  cores("Cores"),
  count("Count"),
  countPerSecond("CountPerSecond"),
  milliCores("MilliCores"),
  milliSeconds("MilliSeconds"),
  nanoCores("NanoCores"),
  percent("Percent"),
  seconds("Seconds"),
  other("Other");

  static MetricUnit fromValue(String value) => switch (value) {
    "ByteSeconds" => .byteSeconds,
    "Bytes" => .bytes,
    "BytesPerSecond" => .bytesPerSecond,
    "Cores" => .cores,
    "Count" => .count,
    "CountPerSecond" => .countPerSecond,
    "MilliCores" => .milliCores,
    "MilliSeconds" => .milliSeconds,
    "NanoCores" => .nanoCores,
    "Percent" => .percent,
    "Seconds" => .seconds,
    "Other" => .other,
    _ => throw ArgumentError('Unknown MetricUnit value: $value'),
  };
}
