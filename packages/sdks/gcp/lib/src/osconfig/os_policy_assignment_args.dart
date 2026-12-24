// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_instance_filter.dart';
import 'os_policy_assignment_os_policy.dart';
import 'os_policy_assignment_rollout.dart';

/// {@template pulumi_osconfig_os_policy_assignment_os_policy_assignment_args_doc}
/// The set of arguments for OsPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_osconfig_os_policy_assignment_os_policy_assignment_args_doc}
class const OsPolicyAssignmentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// OS policy assignment description. Length of the description is limited to 1024 characters.
  final pulumi.Input<String?>? description,

  /// Filter to select VMs. Structure is
  /// documented below.
  required final pulumi.Input<OsPolicyAssignmentInstanceFilter> instanceFilter,

  /// The location for the resource
  required final pulumi.Input<String> location,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// List of OS policies to be applied to the VMs.
  /// Structure is documented below.
  required final pulumi.Input<List<OsPolicyAssignmentOsPolicy>> osPolicies,

  /// The project for the resource
  final pulumi.Input<String?>? project,

  /// Rollout to deploy the OS policy assignment. A rollout
  /// is triggered in the following situations: 1) OSPolicyAssignment is created.
  /// 2) OSPolicyAssignment is updated and the update contains changes to one of
  /// the following fields: - instanceFilter - osPolicies 3) OSPolicyAssignment
  /// is deleted. Structure is documented below.
  required final pulumi.Input<OsPolicyAssignmentRollout> rollout,

  /// Set to true to skip awaiting rollout during resource creation and update.
  final pulumi.Input<bool?>? skipAwaitRollout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'instanceFilter':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
      'location': location,
      'name': ?name,
      'osPolicies':
          pulumi.Input.mapInputValue<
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
      'rollout':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'skipAwaitRollout': ?skipAwaitRollout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceFilter: pulumi.decodeObjectInput(
        map['instanceFilter'],
        OsPolicyAssignmentInstanceFilter.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osPolicies: pulumi.decodeInput(
        map['osPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, OsPolicyAssignmentOsPolicy.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rollout: pulumi.decodeObjectInput(
        map['rollout'],
        OsPolicyAssignmentRollout.fromMap,
      ),
      skipAwaitRollout: pulumi.decodeOptionalInput(
        map['skipAwaitRollout'],
        pulumi.decodeBool,
      ),
    );
  }
}
