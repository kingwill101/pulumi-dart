// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the Provisioning for the managed network of a machine learning workspace.
class const ManagedNetworkProvisionStatus({
  final pulumi.Input<bool?>? sparkReady,

  /// Status for the managed network of a machine learning workspace.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sparkReady': ?sparkReady, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sparkReady: pulumi.decodeOptionalInput(
        map['sparkReady'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
