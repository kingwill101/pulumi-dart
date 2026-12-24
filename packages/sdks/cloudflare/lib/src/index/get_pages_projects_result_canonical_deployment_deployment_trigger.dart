// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_projects_result_canonical_deployment_deployment_trigger_metadata.dart';

class const GetPagesProjectsResultCanonicalDeploymentDeploymentTrigger({
  /// Additional info about the trigger.
  required final pulumi.Input<
    GetPagesProjectsResultCanonicalDeploymentDeploymentTriggerMetadata
  >
  metadata,

  /// What caused the deployment.
  /// Available values: "github:push", "ad*hoc", "deploy*hook".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultCanonicalDeploymentDeploymentTriggerMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GetPagesProjectsResultCanonicalDeploymentDeploymentTriggerMetadata
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
