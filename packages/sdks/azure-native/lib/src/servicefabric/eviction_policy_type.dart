import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the eviction policy for virtual machines in a SPOT node type. Default is Delete.
enum EvictionPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueDeallocate("Deallocate");

  static EvictionPolicyType fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    "Deallocate" => .valueDeallocate,
    _ => throw ArgumentError('Unknown EvictionPolicyType value: $value'),
  };
}
