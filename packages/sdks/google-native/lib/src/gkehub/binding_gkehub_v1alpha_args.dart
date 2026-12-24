// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_v1alpha_binding_gkehub_v1alpha_args_doc}
/// The set of arguments for Binding.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_binding_gkehub_v1alpha_args_doc}
class const BindingGkehubV1alphaArgs({
  /// Optional. Labels for this MembershipBinding.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Required. The ID to use for the MembershipBinding.
  required final pulumi.Input<String> membershipBindingId,
  required final pulumi.Input<String> membershipId,

  /// The resource name for the membershipbinding itself `projects/{project}/locations/{location}/memberships/{membership}/bindings/{membershipbinding}`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// A Scope resource name in the format `projects/*/locations/*/scopes/*`.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labels': ?labels,
      'location': ?location,
      'membershipBindingId': membershipBindingId,
      'membershipId': membershipId,
      'name': ?name,
      'project': ?project,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      membershipBindingId: pulumi.decodeInput(
        map['membershipBindingId'],
        pulumi.decodeString,
      ),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
