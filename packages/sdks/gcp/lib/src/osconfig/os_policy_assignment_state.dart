// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_instance_filter.dart';
import 'os_policy_assignment_os_policy.dart';
import 'os_policy_assignment_rollout.dart';

/// Input properties used for looking up and filtering OsPolicyAssignment resources.
class const OsPolicyAssignmentState({
  /// Output only. Indicates that this revision has been successfully
  /// rolled out in this zone and new VMs will be assigned OS policies from this
  /// revision. For a given OS policy assignment, there is only one revision with
  /// a value of `true` for this field.
  final pulumi.Input<bool?>? baseline,

  /// Output only. Indicates that this revision deletes the OS policy
  /// assignment.
  final pulumi.Input<bool?>? deleted,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// OS policy assignment description. Length of the description is limited to 1024 characters.
  final pulumi.Input<String?>? description,

  /// The etag for this OS policy assignment. If this is provided on
  /// update, it must match the server's etag.
  final pulumi.Input<String?>? etag,

  /// Filter to select VMs. Structure is
  /// documented below.
  final pulumi.Input<OsPolicyAssignmentInstanceFilter?>? instanceFilter,

  /// The location for the resource
  final pulumi.Input<String?>? location,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// List of OS policies to be applied to the VMs.
  /// Structure is documented below.
  final pulumi.Input<List<OsPolicyAssignmentOsPolicy>?>? osPolicies,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// Output only. Indicates that reconciliation is in progress
  /// for the revision. This value is `true` when the `rolloutState` is one of:
  final pulumi.Input<bool?>? reconciling,

  /// Output only. The timestamp that the revision was
  /// created.
  final pulumi.Input<String?>? revisionCreateTime,

  /// Output only. The assignment revision ID A new revision is
  /// committed whenever a rollout is triggered for a OS policy assignment
  final pulumi.Input<String?>? revisionId,

  /// Rollout to deploy the OS policy assignment. A rollout
  /// is triggered in the following situations: 1) OSPolicyAssignment is created.
  /// 2) OSPolicyAssignment is updated and the update contains changes to one of
  /// the following fields: - instanceFilter - osPolicies 3) OSPolicyAssignment
  /// is deleted. Structure is documented below.
  final pulumi.Input<OsPolicyAssignmentRollout?>? rollout,

  /// Output only. OS policy assignment rollout state
  final pulumi.Input<String?>? rolloutState,

  /// Set to true to skip awaiting rollout during resource creation and update.
  final pulumi.Input<bool?>? skipAwaitRollout,

  /// Output only. Server generated unique id for the OS policy assignment
  /// resource.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseline': ?baseline,
      'deleted': ?deleted,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'etag': ?etag,
      'instanceFilter':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'osPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<OsPolicyAssignmentOsPolicy>,
            List<Map<String, dynamic>>
          >(
            osPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  OsPolicyAssignmentOsPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'reconciling': ?reconciling,
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'rollout':
          ?pulumi.Input.mapOptionalInputValue<
            OsPolicyAssignmentRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'rolloutState': ?rolloutState,
      'skipAwaitRollout': ?skipAwaitRollout,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseline: pulumi.decodeOptionalInput(map['baseline'], pulumi.decodeBool),
      deleted: pulumi.decodeOptionalInput(map['deleted'], pulumi.decodeBool),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instanceFilter: pulumi.decodeOptionalObjectInput(
        map['instanceFilter'],
        OsPolicyAssignmentInstanceFilter.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osPolicies: pulumi.decodeOptionalInput(
        map['osPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, OsPolicyAssignmentOsPolicy.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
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
      rollout: pulumi.decodeOptionalObjectInput(
        map['rollout'],
        OsPolicyAssignmentRollout.fromMap,
      ),
      rolloutState: pulumi.decodeOptionalInput(
        map['rolloutState'],
        pulumi.decodeString,
      ),
      skipAwaitRollout: pulumi.decodeOptionalInput(
        map['skipAwaitRollout'],
        pulumi.decodeBool,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
