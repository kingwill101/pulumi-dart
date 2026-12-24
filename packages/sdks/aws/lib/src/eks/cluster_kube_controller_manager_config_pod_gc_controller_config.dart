// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterKubeControllerManagerConfigPodGcControllerConfig({
  /// The number of terminated pods that can exist before the pod garbage collector starts deleting them. Valid range: `0` to `12500`. Refer to the `aws.eks.getClusterVersions` data source for any version-specific constraints.
  final pulumi.Input<int?>? terminatedPodGcThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'terminatedPodGcThreshold': ?terminatedPodGcThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      terminatedPodGcThreshold: pulumi.decodeOptionalInput(
        map['terminatedPodGcThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
