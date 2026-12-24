import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU.
enum IotHubSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueF1("F1"),
  valueS1("S1"),
  valueS2("S2"),
  valueS3("S3"),
  valueB1("B1"),
  valueB2("B2"),
  valueB3("B3");

  static IotHubSku fromValue(String value) => switch (value) {
    "F1" => .valueF1,
    "S1" => .valueS1,
    "S2" => .valueS2,
    "S3" => .valueS3,
    "B1" => .valueB1,
    "B2" => .valueB2,
    "B3" => .valueB3,
    _ => throw ArgumentError('Unknown IotHubSku value: $value'),
  };
}
