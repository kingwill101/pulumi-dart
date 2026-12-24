// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PostureDeployment resources.
class const PostureDeploymentState({
  /// Time the posture deployment was created in UTC.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the posture deployment.
  final pulumi.Input<String?>? description,

  /// This is an output only optional field which will be filled in case when
  /// PostureDeployment state is UPDATE_FAILED or CREATE_FAILED or DELETE_FAILED.
  /// It denotes the desired posture to be deployed.
  final pulumi.Input<String?>? desiredPostureId,

  /// This is an output only optional field which will be filled in case when
  /// PostureDeployment state is UPDATE_FAILED or CREATE_FAILED or DELETE_FAILED.
  /// It denotes the desired posture revisionId to be deployed.
  final pulumi.Input<String?>? desiredPostureRevisionId,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final pulumi.Input<String?>? etag,

  /// This is a output only optional field which will be filled in case where
  /// PostureDeployment enters a failure state like UPDATE_FAILED or
  /// CREATE_FAILED or DELETE_FAILED. It will have the failure message for posture deployment's
  /// CREATE/UPDATE/DELETE methods.
  final pulumi.Input<String?>? failureMessage,

  /// The location of the resource, eg. global`.
  final pulumi.Input<String?>? location,

  /// Name of the posture deployment instance.
  final pulumi.Input<String?>? name,

  /// The parent of the resource, an organization. Format should be `organizations/{organization_id}`.
  final pulumi.Input<String?>? parent,

  /// ID of the posture deployment.
  final pulumi.Input<String?>? postureDeploymentId,

  /// Relative name of the posture which needs to be deployed. It should be in the format:
  /// organizations/{organization_id}/locations/{location}/postures/{posture_id}
  final pulumi.Input<String?>? postureId,

  /// Revision_id the posture which needs to be deployed.
  final pulumi.Input<String?>? postureRevisionId,

  /// If set, there are currently changes in flight to the posture deployment.
  final pulumi.Input<bool?>? reconciling,

  /// State of the posture deployment. A posture deployment can be in the following terminal states:
  /// ACTIVE, CREATE_FAILED, UPDATE_FAILED, DELETE_FAILED.
  final pulumi.Input<String?>? state,

  /// The resource on which the posture should be deployed. This can be in one of the following formats:
  /// projects/{project_number},
  /// folders/{folder_number},
  /// organizations/{organization_id}
  final pulumi.Input<String?>? targetResource,

  /// Time the posture deployment was updated in UTC.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'desiredPostureId': ?desiredPostureId,
      'desiredPostureRevisionId': ?desiredPostureRevisionId,
      'etag': ?etag,
      'failureMessage': ?failureMessage,
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
      'postureDeploymentId': ?postureDeploymentId,
      'postureId': ?postureId,
      'postureRevisionId': ?postureRevisionId,
      'reconciling': ?reconciling,
      'state': ?state,
      'targetResource': ?targetResource,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      desiredPostureId: pulumi.decodeOptionalInput(
        map['desiredPostureId'],
        pulumi.decodeString,
      ),
      desiredPostureRevisionId: pulumi.decodeOptionalInput(
        map['desiredPostureRevisionId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      failureMessage: pulumi.decodeOptionalInput(
        map['failureMessage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      postureDeploymentId: pulumi.decodeOptionalInput(
        map['postureDeploymentId'],
        pulumi.decodeString,
      ),
      postureId: pulumi.decodeOptionalInput(
        map['postureId'],
        pulumi.decodeString,
      ),
      postureRevisionId: pulumi.decodeOptionalInput(
        map['postureRevisionId'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetResource: pulumi.decodeOptionalInput(
        map['targetResource'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
