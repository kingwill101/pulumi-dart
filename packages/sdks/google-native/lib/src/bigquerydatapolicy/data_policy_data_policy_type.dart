import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of data policy.
enum DataPolicyDataPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataPolicyTypeUnspecified("DATA_POLICY_TYPE_UNSPECIFIED"),
  columnLevelSecurityPolicy("COLUMN_LEVEL_SECURITY_POLICY"),
  dataMaskingPolicy("DATA_MASKING_POLICY");

  static DataPolicyDataPolicyType fromValue(String value) => switch (value) {
    "DATA_POLICY_TYPE_UNSPECIFIED" => .dataPolicyTypeUnspecified,
    "COLUMN_LEVEL_SECURITY_POLICY" => .columnLevelSecurityPolicy,
    "DATA_MASKING_POLICY" => .dataMaskingPolicy,
    _ => throw ArgumentError('Unknown DataPolicyDataPolicyType value: $value'),
  };
}
