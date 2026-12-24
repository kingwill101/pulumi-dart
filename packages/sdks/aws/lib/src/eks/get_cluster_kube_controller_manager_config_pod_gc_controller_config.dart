// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterKubeControllerManagerConfigPodGcControllerConfig({
  /// The number of terminated pods that can exist before the pod garbage collector starts deleting them.
  required final pulumi.Input<int> terminatedPodGcThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'terminatedPodGcThreshold': terminatedPodGcThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      terminatedPodGcThreshold: pulumi.decodeInput(
        map['terminatedPodGcThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
