// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the source of connection monitor.
class const ConnectionMonitorSourceResponse({
  /// The source port used by connection monitor.
  final pulumi.Input<int?>? port,

  /// The ID of the resource used as the source by connection monitor.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': ?port, 'resourceId': resourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
