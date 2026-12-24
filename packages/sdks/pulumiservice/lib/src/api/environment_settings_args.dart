// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_environment_settings_args_doc}
/// The set of arguments for EnvironmentSettings.
/// {@endtemplate}
/// {@macro pulumi_api_esc_environment_settings_args_doc}
class const EnvironmentSettingsArgs({
  /// DeletionProtected indicates whether deletion protection should be enabled for this environment. Null means no change.
  final pulumi.Input<bool?>? deletionProtected,

  /// The environment name
  required final pulumi.Input<String> envName,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// Changes to the settings of the environment's secret rotations. Null means no change. Only organizations whose scheduled rotations can run as a service principal accept it.
  final pulumi.Input<dynamic>? secretRotation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionProtected': ?deletionProtected,
      'envName': envName,
      'orgName': orgName,
      'projectName': projectName,
      'secretRotation': ?secretRotation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionProtected: pulumi.decodeOptionalInput(
        map['deletionProtected'],
        pulumi.decodeBool,
      ),
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      secretRotation: pulumi.decodeOptionalInput(
        map['secretRotation'],
        (value) => value,
      ),
    );
  }
}
