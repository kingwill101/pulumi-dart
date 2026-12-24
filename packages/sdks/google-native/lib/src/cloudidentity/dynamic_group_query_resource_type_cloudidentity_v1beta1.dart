import 'package:pulumi/pulumi.dart' as pulumi;

enum DynamicGroupQueryResourceTypeCloudidentityV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  resourceTypeUnspecified("RESOURCE_TYPE_UNSPECIFIED"),
  user("USER");

  static DynamicGroupQueryResourceTypeCloudidentityV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "RESOURCE_TYPE_UNSPECIFIED" => .resourceTypeUnspecified,
    "USER" => .user,
    _ => throw ArgumentError(
      'Unknown DynamicGroupQueryResourceTypeCloudidentityV1beta1 value: $value',
    ),
  };
}
