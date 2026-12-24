// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privateca_v1beta1_get_reusable_config_iam_policy_args_doc}
/// Arguments for getReusableConfigIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_privateca_v1beta1_get_reusable_config_iam_policy_args_doc}
class const GetReusableConfigIamPolicyArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> reusableConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'project': ?project,
      'reusableConfigId': reusableConfigId,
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
      reusableConfigId: pulumi.decodeInput(
        map['reusableConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
