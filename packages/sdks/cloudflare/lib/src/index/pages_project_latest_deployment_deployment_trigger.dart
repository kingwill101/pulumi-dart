// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_latest_deployment_deployment_trigger_metadata.dart';

class const PagesProjectLatestDeploymentDeploymentTrigger({
  /// Additional info about the trigger.
  final pulumi.Input<PagesProjectLatestDeploymentDeploymentTriggerMetadata?>?
  metadata,

  /// What caused the deployment.
  /// Available values: "github:push", "ad*hoc", "deploy*hook".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectLatestDeploymentDeploymentTriggerMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        PagesProjectLatestDeploymentDeploymentTriggerMetadata.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
