// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_get_membership_binding_get_membership_binding_args_doc}
/// Arguments for getMembershipBinding.
/// {@endtemplate}
/// {@macro pulumi_gkehub_get_membership_binding_get_membership_binding_args_doc}
class const GetMembershipBindingArgs({
  /// The location for the GKE Hub Membership Binding.
  /// Currently only `global` is supported.
  required final pulumi.Input<String> location,

  /// The ID of the membership binding.
  required final pulumi.Input<String> membershipBindingId,

  /// The ID of the membership that this binding applies to.
  required final pulumi.Input<String> membershipId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'membershipBindingId': membershipBindingId,
      'membershipId': membershipId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      membershipBindingId: pulumi.decodeInput(
        map['membershipBindingId'],
        pulumi.decodeString,
      ),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
