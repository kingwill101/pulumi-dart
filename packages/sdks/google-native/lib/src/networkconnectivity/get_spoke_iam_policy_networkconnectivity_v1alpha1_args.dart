// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkconnectivity_v1alpha1_get_spoke_iam_policy_networkconnectivity_v1alpha1_args_doc}
/// Arguments for getSpokeIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkconnectivity_v1alpha1_get_spoke_iam_policy_networkconnectivity_v1alpha1_args_doc}
class const GetSpokeIamPolicyNetworkconnectivityV1alpha1Args({
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> spokeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'spokeId': spokeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      spokeId: pulumi.decodeInput(map['spokeId'], pulumi.decodeString),
    );
  }
}
