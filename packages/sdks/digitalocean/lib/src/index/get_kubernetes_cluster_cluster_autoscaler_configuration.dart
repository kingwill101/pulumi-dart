// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterClusterAutoscalerConfiguration({
  final pulumi.Input<List<String>?>? expanders,
  final pulumi.Input<String?>? scaleDownUnneededTime,
  final pulumi.Input<double?>? scaleDownUtilizationThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expanders': ?expanders,
      'scaleDownUnneededTime': ?scaleDownUnneededTime,
      'scaleDownUtilizationThreshold': ?scaleDownUtilizationThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expanders: pulumi.decodeOptionalInput(
        map['expanders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scaleDownUnneededTime: pulumi.decodeOptionalInput(
        map['scaleDownUnneededTime'],
        pulumi.decodeString,
      ),
      scaleDownUtilizationThreshold: pulumi.decodeOptionalInput(
        map['scaleDownUtilizationThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
