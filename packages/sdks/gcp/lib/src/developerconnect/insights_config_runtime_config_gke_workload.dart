// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsConfigRuntimeConfigGkeWorkload({
  /// The name of the GKE cluster.
  /// Format:
  /// `projects/{project}/locations/{location}/clusters/{cluster}`.
  required final pulumi.Input<String> cluster,

  /// (Output)
  /// The name of the GKE deployment.
  /// Format:
  /// `projects/{project}/locations/{location}/clusters/{cluster}/namespaces/{namespace}/deployments/{deployment}`.
  final pulumi.Input<String?>? deployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cluster': cluster, 'deployment': ?deployment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      deployment: pulumi.decodeOptionalInput(
        map['deployment'],
        pulumi.decodeString,
      ),
    );
  }
}
