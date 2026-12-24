// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_rotation_service_principal.dart';

/// {@template pulumi_index_environment_rotation_settings_args_doc}
/// The set of arguments for EnvironmentRotationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_environment_rotation_settings_args_doc}
class const EnvironmentRotationSettingsArgs({
  /// Environment name.
  required final pulumi.Input<String> environment,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// The service principal that runs the environment's secret rotations, with the access it holds.
  required final pulumi.Input<EnvironmentRotationServicePrincipal>
  servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'organization': organization,
      'project': project,
      'servicePrincipal':
          pulumi.Input.mapInputValue<
            EnvironmentRotationServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeObjectInput(
        map['servicePrincipal'],
        EnvironmentRotationServicePrincipal.fromMap,
      ),
    );
  }
}
