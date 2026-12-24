// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FailoverGroupReadWriteEndpointFailoverPolicy({
  /// The grace period in minutes, before failover with data loss is attempted for the read-write endpoint. Required when `mode` is `Automatic`.
  final pulumi.Input<int?>? graceMinutes,

  /// The failover policy of the read-write endpoint for the failover group. Possible values are `Automatic` or `Manual`.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'graceMinutes': ?graceMinutes, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graceMinutes: pulumi.decodeOptionalInput(
        map['graceMinutes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
