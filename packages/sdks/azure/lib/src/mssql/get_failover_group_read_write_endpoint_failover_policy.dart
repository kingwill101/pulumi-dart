// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFailoverGroupReadWriteEndpointFailoverPolicy({
  /// The grace period in minutes, before failover with data loss is attempted for the read-write endpoint.
  required final pulumi.Input<int> graceMinutes,

  /// The failover policy of the read-write endpoint for the Failover Group.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'graceMinutes': graceMinutes, 'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graceMinutes: pulumi.decodeInput(map['graceMinutes'], pulumi.decodeInt),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
