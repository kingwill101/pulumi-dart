import 'package:pulumi/pulumi.dart' as pulumi;

/// The throttling metric type
enum ThrottlingMetricType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  numberOfRequests("NumberOfRequests"),
  numberOfResources("NumberOfResources");

  static ThrottlingMetricType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "NumberOfRequests" => .numberOfRequests,
    "NumberOfResources" => .numberOfResources,
    _ => throw ArgumentError('Unknown ThrottlingMetricType value: $value'),
  };
}
