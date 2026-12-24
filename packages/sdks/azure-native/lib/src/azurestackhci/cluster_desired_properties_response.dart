// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired properties of the cluster.
class const ClusterDesiredPropertiesResponse({
  /// Desired level of diagnostic data emitted by the cluster.
  final pulumi.Input<String?>? diagnosticLevel,

  /// Desired state of Windows Server Subscription.
  final pulumi.Input<String?>? windowsServerSubscription,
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
        pulumi.decodeString,
      ),
      windowsServerSubscription: pulumi.decodeOptionalInput(
        map['windowsServerSubscription'],
        pulumi.decodeString,
      ),
    );
  }
}
