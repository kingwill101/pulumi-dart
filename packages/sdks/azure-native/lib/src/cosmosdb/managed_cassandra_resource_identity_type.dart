import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the resource.
enum ManagedCassandraResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  none("None");

  static ManagedCassandraResourceIdentityType fromValue(String value) =>
      switch (value) {
        "SystemAssigned" => .systemAssigned,
        "None" => .none,
        _ => throw ArgumentError(
          'Unknown ManagedCassandraResourceIdentityType value: $value',
        ),
      };
}
