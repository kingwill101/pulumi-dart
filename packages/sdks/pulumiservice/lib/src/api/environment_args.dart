// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_api_esc_environment_args_doc}
class const EnvironmentArgs({
  /// The name of the environment.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name for the environment.
  required final pulumi.Input<String> project,

  /// Raw YAML body content.
  final pulumi.Input<String?>? yaml,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'orgName': orgName,
      'project': project,
      'yaml': ?yaml,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      yaml: pulumi.decodeOptionalInput(map['yaml'], pulumi.decodeString),
    );
  }
}
