// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_osconfig_v1beta_get_patch_deployment_osconfig_v1beta_args_doc}
/// Arguments for getPatchDeployment.
/// {@endtemplate}
/// {@macro pulumi_osconfig_v1beta_get_patch_deployment_osconfig_v1beta_args_doc}
class const GetPatchDeploymentOsconfigV1betaArgs({
  required final pulumi.Input<String> patchDeploymentId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'patchDeploymentId': patchDeploymentId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      patchDeploymentId: pulumi.decodeInput(
        map['patchDeploymentId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
