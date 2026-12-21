// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'environment_rotation_service_principal.dart';

/// {@template pulumi_index_environment_rotation_settings_args_doc}
/// The set of arguments for EnvironmentRotationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_environment_rotation_settings_args_doc}
class EnvironmentRotationSettingsArgs {
  /// Environment name.
  final pulumi.Input<String> environment;
  /// Organization name.
  final pulumi.Input<String> organization;
  /// Project name.
  final pulumi.Input<String> project;
  /// The service principal that runs the environment's secret rotations, with the access it holds.
  final pulumi.Input<EnvironmentRotationServicePrincipal> servicePrincipal;

  /// Creates a new [EnvironmentRotationSettingsArgs].
  /// [environment] Environment name.
  /// [organization] Organization name.
  /// [project] Project name.
  /// [servicePrincipal] The service principal that runs the environment's secret rotations, with the access it holds.
  const EnvironmentRotationSettingsArgs({
    required this.environment,
    required this.organization,
    required this.project,
    required this.servicePrincipal,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'organization': organization,
      'project': project,
      'servicePrincipal': pulumi.Input.mapInputValue<EnvironmentRotationServicePrincipal, Map<String, dynamic>>(servicePrincipal, (value) => value.toMap()),
    };
  }

  factory EnvironmentRotationSettingsArgs.fromMap(Map<String, dynamic> map) {
    return EnvironmentRotationSettingsArgs(
      environment: pulumi.Input.fromValue(map['environment'] as String),
      organization: pulumi.Input.fromValue(map['organization'] as String),
      project: pulumi.Input.fromValue(map['project'] as String),
      servicePrincipal: pulumi.Input.fromValue(EnvironmentRotationServicePrincipal.fromMap((map['servicePrincipal']! as Map).cast<String, dynamic>())),
    );
  }
}
