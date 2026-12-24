import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource type for the Dynamic Group Query
enum DynamicGroupQueryResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resourceTypeUnspecified("RESOURCE_TYPE_UNSPECIFIED"),
  user("USER");

  static DynamicGroupQueryResourceType fromValue(String value) =>
      switch (value) {
        "RESOURCE_TYPE_UNSPECIFIED" => .resourceTypeUnspecified,
        "USER" => .user,
        _ => throw ArgumentError(
          'Unknown DynamicGroupQueryResourceType value: $value',
        ),
      };
}
