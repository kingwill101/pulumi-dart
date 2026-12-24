// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ospolicy.dart';
import 'ospolicy_assignment_instance_filter.dart';
import 'ospolicy_assignment_rollout.dart';

/// {@template pulumi_osconfig_v1_os_policy_assignment_args_doc}
/// The set of arguments for OsPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_osconfig_v1_os_policy_assignment_args_doc}
class const OsPolicyAssignmentArgs({
  /// OS policy assignment description. Length of the description is limited to 1024 characters.
  final pulumi.Input<String?>? description,

  /// The etag for this OS policy assignment. If this is provided on update, it must match the server's etag.
  final pulumi.Input<String?>? etag,

  /// Filter to select VMs.
  required final pulumi.Input<OSPolicyAssignmentInstanceFilter> instanceFilter,
  final pulumi.Input<String?>? location,

  /// Resource name. Format: `projects/{project_number}/locations/{location}/osPolicyAssignments/{os_policy_assignment_id}` This field is ignored when you create an OS policy assignment.
  final pulumi.Input<String?>? name,

  /// List of OS policies to be applied to the VMs.
  required final pulumi.Input<List<OSPolicy>> osPolicies,

  /// Required. The logical name of the OS policy assignment in the project with the following restrictions: * Must contain only lowercase letters, numbers, and hyphens. * Must start with a letter. * Must be between 1-63 characters. * Must end with a number or a letter. * Must be unique within the project.
  required final pulumi.Input<String> osPolicyAssignmentId,
  final pulumi.Input<String?>? project,

  /// Rollout to deploy the OS policy assignment. A rollout is triggered in the following situations: 1) OSPolicyAssignment is created. 2) OSPolicyAssignment is updated and the update contains changes to one of the following fields: - instance_filter - os_policies 3) OSPolicyAssignment is deleted.
  required final pulumi.Input<OSPolicyAssignmentRollout> rollout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'etag': ?etag,
      'instanceFilter':
          pulumi.Input.mapInputValue<
            OSPolicyAssignmentInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'osPolicies':
          pulumi
              .Input.mapInputValue<List<OSPolicy>, List<Map<String, dynamic>>>(
            osPolicies,
            (value) => pulumi.Input.encodeList<OSPolicy, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'osPolicyAssignmentId': osPolicyAssignmentId,
      'project': ?project,
      'rollout':
          pulumi.Input.mapInputValue<
            OSPolicyAssignmentRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      instanceFilter: pulumi.decodeObjectInput(
        map['instanceFilter'],
        OSPolicyAssignmentInstanceFilter.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osPolicies: pulumi.decodeInput(
        map['osPolicies'],
        (value) => pulumi.decodeObjectList(value, OSPolicy.fromMap),
      ),
      osPolicyAssignmentId: pulumi.decodeInput(
        map['osPolicyAssignmentId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rollout: pulumi.decodeObjectInput(
        map['rollout'],
        OSPolicyAssignmentRollout.fromMap,
      ),
    );
  }
}
