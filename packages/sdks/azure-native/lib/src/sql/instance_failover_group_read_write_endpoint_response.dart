// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read-write endpoint of the failover group instance.
class const InstanceFailoverGroupReadWriteEndpointResponse({
  /// Failover policy of the read-write endpoint for the failover group. If failoverPolicy is Automatic then failoverWithDataLossGracePeriodMinutes is required.
  required final pulumi.Input<String> failoverPolicy,

  /// Grace period before failover with data loss is attempted for the read-write endpoint. If failoverPolicy is Automatic then failoverWithDataLossGracePeriodMinutes is required.
  final pulumi.Input<int?>? failoverWithDataLossGracePeriodMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverPolicy': failoverPolicy,
      'failoverWithDataLossGracePeriodMinutes':
          ?failoverWithDataLossGracePeriodMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverPolicy: pulumi.decodeInput(
        map['failoverPolicy'],
        pulumi.decodeString,
      ),
      failoverWithDataLossGracePeriodMinutes: pulumi.decodeOptionalInput(
        map['failoverWithDataLossGracePeriodMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
