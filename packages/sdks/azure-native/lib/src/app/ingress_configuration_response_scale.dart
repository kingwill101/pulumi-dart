// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Scaling configuration for the ingress component. Required.
class const IngressConfigurationResponseScale({
  /// Maximum number of ingress replicas. Must be greater than or equal to minReplicas.
  final pulumi.Input<int?>? maxReplicas,

  /// Minimum number of ingress replicas. Must be at least 2. Required.
  final pulumi.Input<int?>? minReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': ?maxReplicas,
      'minReplicas': ?minReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeOptionalInput(
        map['maxReplicas'],
        pulumi.decodeInt,
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
    );
  }
}
