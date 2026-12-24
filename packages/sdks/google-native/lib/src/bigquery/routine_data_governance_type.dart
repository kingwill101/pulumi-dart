import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. If set to `DATA_MASKING`, the function is validated and made available as a masking function. For more information, see [Create custom masking routines](https://cloud.google.com/bigquery/docs/user-defined-functions#custom-mask).
enum RoutineDataGovernanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dataGovernanceTypeUnspecified("DATA_GOVERNANCE_TYPE_UNSPECIFIED"),
  dataMasking("DATA_MASKING");

  static RoutineDataGovernanceType fromValue(String value) => switch (value) {
    "DATA_GOVERNANCE_TYPE_UNSPECIFIED" => .dataGovernanceTypeUnspecified,
    "DATA_MASKING" => .dataMasking,
    _ => throw ArgumentError('Unknown RoutineDataGovernanceType value: $value'),
  };
}
