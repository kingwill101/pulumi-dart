// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set.dart';

/// {@template pulumi_securityposture_posture_posture_args_doc}
/// The set of arguments for Posture.
/// {@endtemplate}
/// {@macro pulumi_securityposture_posture_posture_args_doc}
class const PostureArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the posture.
  final pulumi.Input<String?>? description,

  /// Location of the resource, eg: global.
  required final pulumi.Input<String> location,

  /// The parent of the resource, an organization. Format should be `organizations/{organization_id}`.
  required final pulumi.Input<String> parent,

  /// List of policy sets for the posture.
  /// Structure is documented below.
  required final pulumi.Input<List<PosturePolicySet>> policySets,

  /// Id of the posture. It is an immutable field.
  required final pulumi.Input<String> postureId,

  /// State of the posture. Update to state field should not be triggered along with
  /// with other field updates.
  /// Possible values are: `DEPRECATED`, `DRAFT`, `ACTIVE`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'location': location,
      'parent': parent,
      'policySets':
          pulumi.Input.mapInputValue<
            List<PosturePolicySet>,
            List<Map<String, dynamic>>
          >(
            policySets,
            (value) =>
                pulumi.Input.encodeList<PosturePolicySet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'postureId': postureId,
      'state': state,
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      policySets: pulumi.decodeInput(
        map['policySets'],
        (value) => pulumi.decodeObjectList(value, PosturePolicySet.fromMap),
      ),
      postureId: pulumi.decodeInput(map['postureId'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
