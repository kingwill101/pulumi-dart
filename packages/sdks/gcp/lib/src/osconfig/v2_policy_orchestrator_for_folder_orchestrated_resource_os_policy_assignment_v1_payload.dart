// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_instance_filter.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_os_policy.dart';
import 'v2_policy_orchestrator_for_folder_orchestrated_resource_os_policy_assignment_v1_payload_rollout.dart';

class const V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1Payload({
  /// Indicates that this revision has been successfully rolled out in this zone
  /// and new VMs will be assigned OS policies from this revision.
  ///
  /// For a given OS policy assignment, there is only one revision with a value
  /// of 'true' for this field.
  final pulumi.Input<bool?>? baseline,

  /// Indicates that this revision deletes the OS policy assignment.
  final pulumi.Input<bool?>? deleted,

  /// Freeform text describing the purpose of the resource.
  final pulumi.Input<String?>? description,

  /// This checksum is computed by the server based on the value of other
  /// fields, and may be sent on update and delete requests to ensure the
  /// client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Filters to select target VMs for an assignment.
  ///
  /// If more than one filter criteria is specified below, a VM will be selected
  /// if and only if it satisfies all of them.
  required final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadInstanceFilter
  >
  instanceFilter,

  /// Identifier. In form of
  /// * `organizations/{organization_id}/locations/global/policyOrchestrators/{orchestrator_id}`
  /// * `folders/{folder_id}/locations/global/policyOrchestrators/{orchestrator_id}`
  /// * `projects/{project_id_or_number}/locations/global/policyOrchestrators/{orchestrator_id}`
  final pulumi.Input<String?>? name,

  /// List of OS policies to be applied to the VMs.
  required final pulumi.Input<
    List<
      V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicy
    >
  >
  osPolicies,

  /// Set to true, if the there are ongoing changes being applied by the
  /// orchestrator.
  final pulumi.Input<bool?>? reconciling,

  /// The timestamp that the revision was created.
  final pulumi.Input<String?>? revisionCreateTime,

  /// The assignment revision ID
  /// A new revision is committed whenever a rollout is triggered for a OS policy
  /// assignment
  final pulumi.Input<String?>? revisionId,

  /// Message to configure the rollout at the zonal level for the OS policy
  /// assignment.
  required final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadRollout
  >
  rollout,

  /// OS policy assignment rollout state
  /// Possible values:
  /// IN_PROGRESS
  /// CANCELLING
  /// CANCELLED
  /// SUCCEEDED
  final pulumi.Input<String?>? rolloutState,

  /// Server generated unique id for the OS policy assignment resource.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseline': ?baseline,
      'deleted': ?deleted,
      'description': ?description,
      'etag': ?etag,
      'instanceFilter':
          pulumi.Input.mapInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
      'name': ?name,
      'osPolicies':
          pulumi.Input.mapInputValue<
            List<
              V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicy
            >,
            List<Map<String, dynamic>>
          >(
            osPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reconciling': ?reconciling,
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'rollout':
          pulumi.Input.mapInputValue<
            V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'rolloutState': ?rolloutState,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseline: pulumi.decodeOptionalInput(map['baseline'], pulumi.decodeBool),
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeBool),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instanceFilter: pulumi.decodeObjectInput(
        map['instanceFilter'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadInstanceFilter
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osPolicies: pulumi.decodeInput(
        map['osPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicy
              .fromMap,
        ),
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      revisionCreateTime: pulumi.decodeOptionalInput(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      rollout: pulumi.decodeObjectInput(
        map['rollout'],
        V2PolicyOrchestratorForFolderOrchestratedResourceOsPolicyAssignmentV1PayloadRollout
            .fromMap,
      ),
      rolloutState: pulumi.decodeOptionalInput(
        map['rolloutState'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
