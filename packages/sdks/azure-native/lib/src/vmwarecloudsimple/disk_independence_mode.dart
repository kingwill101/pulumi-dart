import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk's independence mode type
enum DiskIndependenceMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePersistent("persistent"),
  valueIndependentPersistent("independent_persistent"),
  valueIndependentNonpersistent("independent_nonpersistent");

  static DiskIndependenceMode fromValue(String value) => switch (value) {
    "persistent" => .valuePersistent,
    "independent_persistent" => .valueIndependentPersistent,
    "independent_nonpersistent" => .valueIndependentNonpersistent,
    _ => throw ArgumentError('Unknown DiskIndependenceMode value: $value'),
  };
}
