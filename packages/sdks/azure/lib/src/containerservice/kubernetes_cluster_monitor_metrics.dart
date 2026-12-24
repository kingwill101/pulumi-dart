// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterMonitorMetrics({
  /// Specifies a comma-separated list of Kubernetes annotation keys that will be used in the resource's labels metric.
  final pulumi.Input<String?>? annotationsAllowed,

  /// Specifies a Comma-separated list of additional Kubernetes label keys that will be used in the resource's labels metric.
  ///
  /// &gt; **Note:** Both properties `annotationsAllowed` and `labelsAllowed` are required if you are enabling Managed Prometheus with an existing Azure Monitor Workspace.
  final pulumi.Input<String?>? labelsAllowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationsAllowed': ?annotationsAllowed,
      'labelsAllowed': ?labelsAllowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationsAllowed: pulumi.decodeOptionalInput(
        map['annotationsAllowed'],
        pulumi.decodeString,
      ),
      labelsAllowed: pulumi.decodeOptionalInput(
        map['labelsAllowed'],
        pulumi.decodeString,
      ),
    );
  }
}
