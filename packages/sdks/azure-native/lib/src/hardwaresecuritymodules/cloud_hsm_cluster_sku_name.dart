import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku name of the Cloud HSM Cluster
enum CloudHsmClusterSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandardB1("Standard_B1"),
  valueStandardB10("Standard B10");

  static CloudHsmClusterSkuName fromValue(String value) => switch (value) {
    "Standard_B1" => .valueStandardB1,
    "Standard B10" => .valueStandardB10,
    _ => throw ArgumentError('Unknown CloudHsmClusterSkuName value: $value'),
  };
}
