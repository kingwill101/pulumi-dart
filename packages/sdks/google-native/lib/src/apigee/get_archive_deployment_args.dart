// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_archive_deployment_args_doc}
/// Arguments for getArchiveDeployment.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_archive_deployment_args_doc}
class const GetArchiveDeploymentArgs({
  required final pulumi.Input<String> archiveDeploymentId,
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveDeploymentId': archiveDeploymentId,
      'environmentId': environmentId,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveDeploymentId: pulumi.decodeInput(
        map['archiveDeploymentId'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
