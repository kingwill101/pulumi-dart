// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudiot_v1_get_registry_iam_policy_args_doc}
/// Arguments for getRegistryIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudiot_v1_get_registry_iam_policy_args_doc}
class const GetRegistryIamPolicyArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> registryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'registryId': registryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      registryId: pulumi.decodeInput(map['registryId'], pulumi.decodeString),
    );
  }
}
