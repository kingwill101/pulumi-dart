// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the Kubernetes custom resource.
class const ActiveDirectoryConnectorStatusResponse({
  /// The time that the custom resource was last updated.
  final pulumi.Input<String?>? lastUpdateTime,

  /// The version of the replicaSet associated with the AD connector custom resource.
  final pulumi.Input<double?>? observedGeneration,

  /// The state of the AD connector custom resource.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdateTime': ?lastUpdateTime,
      'observedGeneration': ?observedGeneration,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdateTime: pulumi.decodeOptionalInput(
        map['lastUpdateTime'],
        pulumi.decodeString,
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeNumber,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
