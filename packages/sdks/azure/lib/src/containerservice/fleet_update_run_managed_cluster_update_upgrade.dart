// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetUpdateRunManagedClusterUpdateUpgrade({
  /// Specifies the Kubernetes version to upgrade the member clusters to. This is required if `type` is set to `Full`.
  final pulumi.Input<String?>? kubernetesVersion,

  /// Specifies the type of upgrade to perform. Possible values are `Full` and `NodeImageOnly`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesVersion': ?kubernetesVersion,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
