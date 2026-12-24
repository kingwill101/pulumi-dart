import 'package:pulumi/pulumi.dart' as pulumi;

enum CloudProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aws("aws"),
  azureNative("azure-native"),
  gcp("gcp"),
  kubernetes("kubernetes"),
  oci("oci");

  static CloudProvider fromValue(String value) => switch (value) {
    "aws" => .aws,
    "azure-native" => .azureNative,
    "gcp" => .gcp,
    "kubernetes" => .kubernetes,
    "oci" => .oci,
    _ => throw ArgumentError('Unknown CloudProvider value: $value'),
  };
}
