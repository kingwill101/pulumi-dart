// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The upgrade to apply to a ManagedCluster.
class const ManagedClusterUpgradeSpec({
  /// The Kubernetes version to upgrade the member clusters to.
  final pulumi.Input<String?>? kubernetesVersion,

  /// ManagedClusterUpgradeType is the type of upgrade to be applied.
  required final pulumi.Input<dynamic> type,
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
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
