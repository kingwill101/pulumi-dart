// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../accesscontextmanager/condition.dart';

/// {@template pulumi_workstations_v1beta_workstation_cluster_workstation_config_workstation_iam_binding_workstations_v1beta_args_doc}
/// The set of arguments for WorkstationClusterWorkstationConfigWorkstationIamBinding.
/// {@endtemplate}
/// {@macro pulumi_workstations_v1beta_workstation_cluster_workstation_config_workstation_iam_binding_workstations_v1beta_args_doc}
class const WorkstationClusterWorkstationConfigWorkstationIamBindingWorkstationsV1betaArgs({
  /// An IAM Condition for a given binding.
  final pulumi.Input<Condition?>? condition,

  /// Identities that will be granted the privilege in role. Each entry can have one of the following values:
  ///
  /// * user:{emailid}: An email address that represents a specific Google account. For example, alice@gmail.com or joe@example.com.
  /// * serviceAccount:{emailid}: An email address that represents a service account. For example, my-other-app@appspot.gserviceaccount.com.
  /// * group:{emailid}: An email address that represents a Google group. For example, admins@example.com.
  /// * domain:{domain}: A G Suite domain (primary, instead of alias) name that represents all the users of that domain. For example, google.com or example.com.
  required final pulumi.Input<List<String>> members,

  /// The name of the resource to manage IAM policies for.
  required final pulumi.Input<String> name,

  /// The role that should be applied. Only one `IamBinding` can be used per role.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            condition,
            (value) => value.toMap(),
          ),
      'members': members,
      'name': name,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        Condition.fromMap,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
