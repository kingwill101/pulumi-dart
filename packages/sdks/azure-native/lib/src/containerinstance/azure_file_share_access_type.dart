import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how Container Groups can access the Azure file share i.e. all CG will share same Azure file share or going to have exclusive file share.
enum AzureFileShareAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shared("Shared"),
  exclusive("Exclusive");

  static AzureFileShareAccessType fromValue(String value) => switch (value) {
    "Shared" => .shared,
    "Exclusive" => .exclusive,
    _ => throw ArgumentError('Unknown AzureFileShareAccessType value: $value'),
  };
}
