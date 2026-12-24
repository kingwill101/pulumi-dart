// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatorLogDeliveryReplicatorLogDeliveryCloudwatchLogs({
  /// Boolean whether to enable log delivery to CloudWatch Logs.
  required final pulumi.Input<bool> enabled,

  /// Name of CloudWatch Logs log group. Required if `enabled` is `true`. If `enabled` is `false`, this value must not be set.
  final pulumi.Input<String?>? logGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'logGroup': ?logGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
