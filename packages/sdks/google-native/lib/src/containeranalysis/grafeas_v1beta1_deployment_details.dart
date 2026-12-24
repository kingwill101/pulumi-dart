// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_containeranalysis_v1beta1.dart';

/// Details of a deployment occurrence.
class const GrafeasV1beta1DeploymentDetails({
  /// Deployment history for the resource.
  required final pulumi.Input<DeploymentContaineranalysisV1beta1> deployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployment':
          pulumi.Input.mapInputValue<
            DeploymentContaineranalysisV1beta1,
            Map<String, dynamic>
          >(deployment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployment: pulumi.decodeObjectInput(
        map['deployment'],
        DeploymentContaineranalysisV1beta1.fromMap,
      ),
    );
  }
}
