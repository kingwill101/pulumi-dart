import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the target storage access type.
enum TargetStorageAccessType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueShared("Shared"),
  valueExclusive("Exclusive");

  static TargetStorageAccessType fromValue(String value) => switch (value) {
    "Shared" => .valueShared,
    "Exclusive" => .valueExclusive,
    _ => throw ArgumentError('Unknown TargetStorageAccessType value: $value'),
  };
}
