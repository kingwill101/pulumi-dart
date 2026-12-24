// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectorKubernetesClusterRole({
  /// External ID that Continuum presents when assuming `roleArn`. Continuum does not return this value, so it is not populated by import.
  final pulumi.Input<String?>? externalId,

  /// ARN of the IAM role that Continuum assumes to read Kubernetes cluster context.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'externalId': ?externalId, 'roleArn': roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
