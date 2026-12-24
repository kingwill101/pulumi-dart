import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of usage set for this internal range.
enum InternalRangeUsageNetworkconnectivityV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  usageUnspecified("USAGE_UNSPECIFIED"),
  forVpc("FOR_VPC"),
  externalToVpc("EXTERNAL_TO_VPC");

  static InternalRangeUsageNetworkconnectivityV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "USAGE_UNSPECIFIED" => .usageUnspecified,
    "FOR_VPC" => .forVpc,
    "EXTERNAL_TO_VPC" => .externalToVpc,
    _ => throw ArgumentError(
      'Unknown InternalRangeUsageNetworkconnectivityV1alpha1 value: $value',
    ),
  };
}
