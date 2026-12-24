// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rolling_update_daemon_set.dart';

/// DaemonSetUpdateStrategy is a struct used to control the update strategy for a DaemonSet.
class const DaemonSetUpdateStrategy({
  /// Rolling update config params. Present only if type = "RollingUpdate".
  final pulumi.Input<RollingUpdateDaemonSet?>? rollingUpdate,

  /// Type of daemon set update. Can be "RollingUpdate" or "OnDelete". Default is RollingUpdate.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rollingUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            RollingUpdateDaemonSet,
            Map<String, dynamic>
          >(rollingUpdate, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rollingUpdate: pulumi.decodeOptionalObjectInput(
        map['rollingUpdate'],
        RollingUpdateDaemonSet.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
