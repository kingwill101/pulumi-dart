// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_composer_get_user_workloads_config_map_get_user_workloads_config_map_args_doc}
/// Arguments for getUserWorkloadsConfigMap.
/// {@endtemplate}
/// {@macro pulumi_composer_get_user_workloads_config_map_get_user_workloads_config_map_args_doc}
class const GetUserWorkloadsConfigMapArgs({
  /// Environment where the ConfigMap is stored.
  required final pulumi.Input<String> environment,

  /// Name of the ConfigMap.
  required final pulumi.Input<String> name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The location or Compute Engine region of the environment.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'name': name,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
