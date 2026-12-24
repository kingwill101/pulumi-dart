// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The kubernetes service connection configuration
class const DefenderForContainersAwsOfferingKubernetesServiceResponse({
  /// The cloud role ARN in AWS for this feature used for provisioning resources
  final pulumi.Input<String?>? cloudRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudRoleArn': ?cloudRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
