// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolNotificationFilterOrigin({
  /// If set true, disable notifications for this type of resource (pool or origin).
  final pulumi.Input<bool?>? disable,

  /// If present, send notifications only for this health status (e.g. false for only DOWN events). Use null to reset (all events).
  final pulumi.Input<bool?>? healthy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disable': ?disable, 'healthy': ?healthy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disable: pulumi.decodeOptionalInput(map['disable'], pulumi.decodeBool),
      healthy: pulumi.decodeOptionalInput(map['healthy'], pulumi.decodeBool),
    );
  }
}
