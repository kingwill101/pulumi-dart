import 'package:pulumi/pulumi.dart' as pulumi;

/// Is package timestamped so it can ignore the certificate expiry date
enum PackageTimestamped(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTimestamped("Timestamped"),
  valueNotTimestamped("NotTimestamped");

  static PackageTimestamped fromValue(String value) => switch (value) {
    "Timestamped" => .valueTimestamped,
    "NotTimestamped" => .valueNotTimestamped,
    _ => throw ArgumentError('Unknown PackageTimestamped value: $value'),
  };
}
