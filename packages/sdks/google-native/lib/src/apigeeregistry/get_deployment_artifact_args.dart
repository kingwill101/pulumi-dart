// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigeeregistry_v1_get_deployment_artifact_args_doc}
/// Arguments for getDeploymentArtifact.
/// {@endtemplate}
/// {@macro pulumi_apigeeregistry_v1_get_deployment_artifact_args_doc}
class const GetDeploymentArtifactArgs({
  required final pulumi.Input<String> apiId,
  required final pulumi.Input<String> artifactId,
  required final pulumi.Input<String> deploymentId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'artifactId': artifactId,
      'deploymentId': deploymentId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      artifactId: pulumi.decodeInput(map['artifactId'], pulumi.decodeString),
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
