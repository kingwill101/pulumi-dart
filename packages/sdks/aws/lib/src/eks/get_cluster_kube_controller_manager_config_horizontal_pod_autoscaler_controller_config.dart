// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterKubeControllerManagerConfigHorizontalPodAutoscalerControllerConfig({
  /// The interval between each sync of the horizontal pod autoscaler.
  required final pulumi.Input<String> horizontalPodAutoscalerSyncPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'horizontalPodAutoscalerSyncPeriod': horizontalPodAutoscalerSyncPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      horizontalPodAutoscalerSyncPeriod: pulumi.decodeInput(
        map['horizontalPodAutoscalerSyncPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
