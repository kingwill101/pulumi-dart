// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildxBuilderKubernetesRequests({
  /// CPU limit for the Kubernetes pod.
  final pulumi.Input<String?>? cpu,

  /// Ephemeral storage limit for the Kubernetes pod.
  final pulumi.Input<String?>? ephemeralStorage,

  /// Memory limit for the Kubernetes pod.
  final pulumi.Input<String?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'ephemeralStorage': ?ephemeralStorage,
      'memory': ?memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      ephemeralStorage: pulumi.decodeOptionalInput(
        map['ephemeralStorage'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
