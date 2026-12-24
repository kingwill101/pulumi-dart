import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU Family of the managed HSM Pool
enum ManagedHsmSkuFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  b("B"),
  c("C");

  static ManagedHsmSkuFamily fromValue(String value) => switch (value) {
    "B" => .b,
    "C" => .c,
    _ => throw ArgumentError('Unknown ManagedHsmSkuFamily value: $value'),
  };
}
