import 'package:pulumi/pulumi.dart' as pulumi;

/// The Virtual Machine Scale Set eviction policy to use. This cannot be specified unless the scaleSetPriority is 'Spot'. If not specified, the default is 'Delete'.
enum ScaleSetEvictionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueDeallocate("Deallocate");

  static ScaleSetEvictionPolicy fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    "Deallocate" => .valueDeallocate,
    _ => throw ArgumentError('Unknown ScaleSetEvictionPolicy value: $value'),
  };
}
