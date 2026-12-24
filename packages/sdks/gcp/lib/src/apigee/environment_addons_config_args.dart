// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_environment_addons_config_environment_addons_config_args_doc}
/// The set of arguments for EnvironmentAddonsConfig.
/// {@endtemplate}
/// {@macro pulumi_apigee_environment_addons_config_environment_addons_config_args_doc}
class const EnvironmentAddonsConfigArgs({
  /// Flag to enable/disable Analytics.
  final pulumi.Input<bool?>? analyticsEnabled,

  /// The Apigee environment group associated with the Apigee environment,
  /// in the format `organizations/{{org_name}}/environments/{{env_name}}`.
  required final pulumi.Input<String> envId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticsEnabled': ?analyticsEnabled,
      'envId': envId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticsEnabled: pulumi.decodeOptionalInput(
        map['analyticsEnabled'],
        pulumi.decodeBool,
      ),
      envId: pulumi.decodeInput(map['envId'], pulumi.decodeString),
    );
  }
}
