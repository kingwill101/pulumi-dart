// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_membership_configmanagement.dart';
import 'feature_membership_mesh.dart';
import 'feature_membership_policycontroller.dart';

/// {@template pulumi_gkehub_feature_membership_feature_membership_args_doc}
/// The set of arguments for FeatureMembership.
/// {@endtemplate}
/// {@macro pulumi_gkehub_feature_membership_feature_membership_args_doc}
class const FeatureMembershipArgs({
  /// Config Management-specific spec. Structure is documented below.
  final pulumi.Input<FeatureMembershipConfigmanagement?>? configmanagement,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of the feature
  required final pulumi.Input<String> feature,

  /// The location of the feature
  required final pulumi.Input<String> location,

  /// The name of the membership
  required final pulumi.Input<String> membership,

  /// The location of the membership, for example, "us-central1". Default is "global".
  final pulumi.Input<String?>? membershipLocation,

  /// Service mesh specific spec. Structure is documented below.
  final pulumi.Input<FeatureMembershipMesh?>? mesh,

  /// Policy Controller-specific spec. Structure is documented below.
  final pulumi.Input<FeatureMembershipPolicycontroller?>? policycontroller,

  /// The project of the feature
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipConfigmanagement,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'feature': feature,
      'location': location,
      'membership': membership,
      'membershipLocation': ?membershipLocation,
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipMesh,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureMembershipPolicycontroller,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeOptionalObjectInput(
        map['configmanagement'],
        FeatureMembershipConfigmanagement.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      feature: pulumi.decodeInput(map['feature'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      membership: pulumi.decodeInput(map['membership'], pulumi.decodeString),
      membershipLocation: pulumi.decodeOptionalInput(
        map['membershipLocation'],
        pulumi.decodeString,
      ),
      mesh: pulumi.decodeOptionalObjectInput(
        map['mesh'],
        FeatureMembershipMesh.fromMap,
      ),
      policycontroller: pulumi.decodeOptionalObjectInput(
        map['policycontroller'],
        FeatureMembershipPolicycontroller.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
