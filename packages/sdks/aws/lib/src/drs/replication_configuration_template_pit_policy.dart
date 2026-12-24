// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationConfigurationTemplatePitPolicy({
  /// Whether this rule is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// How often, in the chosen units, a snapshot should be taken.
  required final pulumi.Input<int> interval,

  /// Duration to retain a snapshot for, in the chosen `units`.
  required final pulumi.Input<int> retentionDuration,

  /// ID of the rule. Valid values are integers.
  final pulumi.Input<int?>? ruleId,

  /// Units used to measure the `interval` and `retentionDuration`. Valid values are `MINUTE`, `HOUR`, and `DAY`.
  required final pulumi.Input<String> units,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'interval': interval,
      'retentionDuration': retentionDuration,
      'ruleId': ?ruleId,
      'units': units,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      retentionDuration: pulumi.decodeInput(
        map['retentionDuration'],
        pulumi.decodeInt,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeInt),
      units: pulumi.decodeInput(map['units'], pulumi.decodeString),
    );
  }
}
