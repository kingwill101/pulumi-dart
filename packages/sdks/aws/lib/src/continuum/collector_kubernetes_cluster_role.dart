// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class CollectorKubernetesClusterRole {
  /// External ID that Continuum presents when assuming `roleArn`. Continuum does not return this value, so it is not populated by import.
  final pulumi.Input<String?>? externalId;
  /// ARN of the IAM role that Continuum assumes to read Kubernetes cluster context.
  final pulumi.Input<String> roleArn;

  /// Creates a new [CollectorKubernetesClusterRole].
  /// [externalId] External ID that Continuum presents when assuming `roleArn`. Continuum does not return this value, so it is not populated by import.
  /// [roleArn] ARN of the IAM role that Continuum assumes to read Kubernetes cluster context.
  const CollectorKubernetesClusterRole({
    this.externalId,
    required this.roleArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalId': ?externalId,
      'roleArn': roleArn,
    };
  }

  factory CollectorKubernetesClusterRole.fromMap(Map<String, dynamic> map) {
    return CollectorKubernetesClusterRole(
      externalId: (() { final guardedValue = map['externalId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      roleArn: pulumi.Input.fromValue(map['roleArn'] as String),
    );
  }
}
