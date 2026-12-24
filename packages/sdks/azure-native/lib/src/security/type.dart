import 'package:pulumi/pulumi.dart' as pulumi;

/// The Vulnerability Assessment solution to be provisioned. Can be either 'TVM' or 'Qualys'
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  qualys("Qualys"),
  tVM("TVM");

  static Type fromValue(String value) => switch (value) {
    "Qualys" => .qualys,
    "TVM" => .tVM,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
