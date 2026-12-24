import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows author to indicate if the task is ready to use or not. If not set, then it will default to INACTIVE.
enum EnterpriseCrmEventbusProtoTaskMetadataStatus(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedStatus("UNSPECIFIED_STATUS"),
  defaultInactive("DEFAULT_INACTIVE"),
  active("ACTIVE");

  static EnterpriseCrmEventbusProtoTaskMetadataStatus fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED_STATUS" => .unspecifiedStatus,
        "DEFAULT_INACTIVE" => .defaultInactive,
        "ACTIVE" => .active,
        _ => throw ArgumentError(
          'Unknown EnterpriseCrmEventbusProtoTaskMetadataStatus value: $value',
        ),
      };
}
