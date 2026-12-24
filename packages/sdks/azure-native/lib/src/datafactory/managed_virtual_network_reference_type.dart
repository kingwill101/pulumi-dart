import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed Virtual Network reference type.
enum ManagedVirtualNetworkReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managedVirtualNetworkReference("ManagedVirtualNetworkReference");

  static ManagedVirtualNetworkReferenceType fromValue(String value) =>
      switch (value) {
        "ManagedVirtualNetworkReference" => .managedVirtualNetworkReference,
        _ => throw ArgumentError(
          'Unknown ManagedVirtualNetworkReferenceType value: $value',
        ),
      };
}
