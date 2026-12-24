import 'package:pulumi/pulumi.dart' as pulumi;

/// The specified filter type
enum DashboardFilterFilterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  filterTypeUnspecified("FILTER_TYPE_UNSPECIFIED"),
  resourceLabel("RESOURCE_LABEL"),
  metricLabel("METRIC_LABEL"),
  userMetadataLabel("USER_METADATA_LABEL"),
  systemMetadataLabel("SYSTEM_METADATA_LABEL"),
  group("GROUP");

  static DashboardFilterFilterType fromValue(String value) => switch (value) {
    "FILTER_TYPE_UNSPECIFIED" => .filterTypeUnspecified,
    "RESOURCE_LABEL" => .resourceLabel,
    "METRIC_LABEL" => .metricLabel,
    "USER_METADATA_LABEL" => .userMetadataLabel,
    "SYSTEM_METADATA_LABEL" => .systemMetadataLabel,
    "GROUP" => .group,
    _ => throw ArgumentError('Unknown DashboardFilterFilterType value: $value'),
  };
}
