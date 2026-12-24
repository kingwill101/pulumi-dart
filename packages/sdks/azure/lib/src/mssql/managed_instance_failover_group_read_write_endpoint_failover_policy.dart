// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedInstanceFailoverGroupReadWriteEndpointFailoverPolicy({
  /// Applies only if `mode` is `Automatic`. The grace period in minutes before failover with data loss is attempted.
  final pulumi.Input<int?>? graceMinutes,

  /// The failover mode. Possible values are `Automatic` or `Manual`.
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
