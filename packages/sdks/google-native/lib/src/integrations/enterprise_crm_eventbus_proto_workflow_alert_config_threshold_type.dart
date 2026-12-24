import 'package:pulumi/pulumi.dart' as pulumi;

/// The threshold type, whether lower(expected_min) or upper(expected_max), for which this alert is being configured. If value falls below expected_min or exceeds expected_max, an alert will be fired.
enum EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedThresholdType("UNSPECIFIED_THRESHOLD_TYPE"),
  expectedMin("EXPECTED_MIN"),
  expectedMax("EXPECTED_MAX");

  static EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED_THRESHOLD_TYPE" => .unspecifiedThresholdType,
    "EXPECTED_MIN" => .expectedMin,
    "EXPECTED_MAX" => .expectedMax,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoWorkflowAlertConfigThresholdType value: $value',
    ),
  };
}
