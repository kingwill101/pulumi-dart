// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired properties of the cluster.
class const ClusterDesiredProperties({
  /// Desired level of diagnostic data emitted by the cluster.
  final pulumi.Input<dynamic>? diagnosticLevel,

  /// Desired state of Windows Server Subscription.
  final pulumi.Input<dynamic>? windowsServerSubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticLevel': ?diagnosticLevel,
      'windowsServerSubscription': ?windowsServerSubscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticLevel: pulumi.decodeOptionalInput(
        map['diagnosticLevel'],
        (value) => value,
      ),
      windowsServerSubscription: pulumi.decodeOptionalInput(
        map['windowsServerSubscription'],
        (value) => value,
      ),
    );
  }
}
