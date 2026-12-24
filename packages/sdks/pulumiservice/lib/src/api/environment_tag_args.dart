// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_environment_tag_args_doc}
/// The set of arguments for EnvironmentTag.
/// {@endtemplate}
/// {@macro pulumi_api_esc_environment_tag_args_doc}
class const EnvironmentTagArgs({
  /// The environment name
  required final pulumi.Input<String> envName,

  /// The name
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// The value
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envName': envName,
      'name': name,
      'orgName': orgName,
      'projectName': projectName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
