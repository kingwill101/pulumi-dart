import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum BucketOwnerAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fULL("FULL"),
  nONE("NONE"),
  rEADONLY("READ_ONLY");

  static BucketOwnerAccess fromValue(String value) => switch (value) {
    "FULL" => .fULL,
    "NONE" => .nONE,
    "READ_ONLY" => .rEADONLY,
    _ => throw ArgumentError('Unknown BucketOwnerAccess value: $value'),
  };
}
