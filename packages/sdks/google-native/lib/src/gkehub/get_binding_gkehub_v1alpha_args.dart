// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkehub_v1alpha_get_binding_gkehub_v1alpha_args_doc}
/// Arguments for getBinding.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha_get_binding_gkehub_v1alpha_args_doc}
class const GetBindingGkehubV1alphaArgs({
  required final pulumi.Input<String> bindingId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> membershipId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingId': bindingId,
      'location': location,
      'membershipId': membershipId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingId: pulumi.decodeInput(map['bindingId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
