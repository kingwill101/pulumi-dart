// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters that define the retention policy for flow log.
class RetentionPolicyParametersResponse {
  /// Number of days to retain flow log records.
  final pulumi.Input<int?>? days;

  /// Flag to enable/disable retention.
  final pulumi.Input<bool?>? enabled;

  /// Creates a new [RetentionPolicyParametersResponse].
  /// [days] Number of days to retain flow log records.
  /// [enabled] Flag to enable/disable retention.
  new({pulumi.Input<int?>? days, pulumi.Input<bool?>? enabled})
    : days = days ?? pulumi.Input.fromValue(0),
      enabled = enabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'days': ?days, 'enabled': ?enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(map['days'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
