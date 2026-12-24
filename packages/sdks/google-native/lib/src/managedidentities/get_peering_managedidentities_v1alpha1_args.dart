// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedidentities_v1alpha1_get_peering_managedidentities_v1alpha1_args_doc}
/// Arguments for getPeering.
/// {@endtemplate}
/// {@macro pulumi_managedidentities_v1alpha1_get_peering_managedidentities_v1alpha1_args_doc}
class const GetPeeringManagedidentitiesV1alpha1Args({
  required final pulumi.Input<String> peeringId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'peeringId': peeringId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peeringId: pulumi.decodeInput(map['peeringId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
