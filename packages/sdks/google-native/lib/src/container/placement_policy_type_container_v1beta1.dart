import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of placement.
enum PlacementPolicyTypeContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  compact("COMPACT");

  static PlacementPolicyTypeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "COMPACT" => .compact,
        _ => throw ArgumentError(
          'Unknown PlacementPolicyTypeContainerV1beta1 value: $value',
        ),
      };
}
