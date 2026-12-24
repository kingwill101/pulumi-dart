// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_deploymentmanager_v2beta_get_type_provider_deploymentmanager_v2beta_args_doc}
/// Arguments for getTypeProvider.
/// {@endtemplate}
/// {@macro pulumi_deploymentmanager_v2beta_get_type_provider_deploymentmanager_v2beta_args_doc}
class const GetTypeProviderDeploymentmanagerV2betaArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> typeProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'typeProvider': typeProvider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      typeProvider: pulumi.decodeInput(
        map['typeProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
