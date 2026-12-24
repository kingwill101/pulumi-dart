// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig({
  /// Access point ID used.
  required final pulumi.Input<String> accessPointId,

  /// Whether the Amazon ECS task IAM role defined in a task definition is used when mounting the Amazon EFS file system.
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
