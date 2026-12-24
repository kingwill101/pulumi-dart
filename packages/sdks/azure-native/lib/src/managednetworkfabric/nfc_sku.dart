import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Fabric Controller SKU.
enum NfcSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valueHighPerformance("HighPerformance");

  static NfcSku fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "HighPerformance" => .valueHighPerformance,
    _ => throw ArgumentError('Unknown NfcSku value: $value'),
  };
}
