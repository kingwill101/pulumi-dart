import 'package:pulumi/pulumi.dart' as pulumi;

/// The readiness.
enum Readiness(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  closingDown("ClosingDown"),
  deprecated("Deprecated"),
  gA("GA"),
  inDevelopment("InDevelopment"),
  internalOnly("InternalOnly"),
  privatePreview("PrivatePreview"),
  publicPreview("PublicPreview"),
  removedFromARM("RemovedFromARM"),
  retired("Retired");

  static Readiness fromValue(String value) => switch (value) {
    "ClosingDown" => .closingDown,
    "Deprecated" => .deprecated,
    "GA" => .gA,
    "InDevelopment" => .inDevelopment,
    "InternalOnly" => .internalOnly,
    "PrivatePreview" => .privatePreview,
    "PublicPreview" => .publicPreview,
    "RemovedFromARM" => .removedFromARM,
    "Retired" => .retired,
    _ => throw ArgumentError('Unknown Readiness value: $value'),
  };
}
