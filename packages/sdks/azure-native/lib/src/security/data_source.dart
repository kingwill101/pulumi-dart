import 'package:pulumi/pulumi.dart' as pulumi;

enum DataSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  twinData("TwinData");

  static DataSource fromValue(String value) => switch (value) {
    "TwinData" => .twinData,
    _ => throw ArgumentError('Unknown DataSource value: $value'),
  };
}
