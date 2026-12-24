import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the disk mode.
enum DiskMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePersistent("persistent"),
  valueIndependentPersistent("independent_persistent"),
  valueIndependentNonpersistent("independent_nonpersistent");

  static DiskMode fromValue(String value) => switch (value) {
    "persistent" => .valuePersistent,
    "independent_persistent" => .valueIndependentPersistent,
    "independent_nonpersistent" => .valueIndependentNonpersistent,
    _ => throw ArgumentError('Unknown DiskMode value: $value'),
  };
}
