import 'package:pulumi/pulumi.dart' as pulumi;

/// Eviction Policy to follow when evicting Spot VMs.
enum EvictionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("Delete"),
  deallocate("Deallocate");

  static EvictionPolicy fromValue(String value) => switch (value) {
    "Delete" => .delete,
    "Deallocate" => .deallocate,
    _ => throw ArgumentError('Unknown EvictionPolicy value: $value'),
  };
}
