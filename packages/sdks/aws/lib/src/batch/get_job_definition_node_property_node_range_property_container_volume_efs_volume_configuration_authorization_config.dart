// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfigurationAuthorizationConfig({
  /// Amazon EFS access point ID to use.
  required final pulumi.Input<String> accessPointId,

  /// Whether or not to use the AWS Batch job IAM role defined in a job definition when mounting the Amazon EFS file system.
  required final pulumi.Input<String> iam,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessPointId': accessPointId, 'iam': iam};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointId: pulumi.decodeInput(
        map['accessPointId'],
        pulumi.decodeString,
      ),
      iam: pulumi.decodeInput(map['iam'], pulumi.decodeString),
    );
  }
}
